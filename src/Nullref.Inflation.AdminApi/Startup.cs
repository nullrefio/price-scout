using System.Globalization;
using System.IO.Compression;
using System.Net;
using System.Reflection;
using Microsoft.AspNetCore.HttpOverrides;
using System.Text;
using System.Text.Json.Serialization;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc.ModelBinding;
using Microsoft.AspNetCore.ResponseCompression;
using Microsoft.IdentityModel.Tokens;
using NodaTime;
using NodaTime.Serialization.SystemTextJson;
using Nullref.Inflation.AdminApi.Controllers;
using Nullref.Inflation.AdminApi.Exceptions;
using Nullref.Inflation.AdminApi.Middleware;
using Nullref.Inflation.AdminServices.Features.Statistics.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Product.Services;
using Serilog;

[assembly: ApiConventionType(typeof(DefaultApiResponses))]

namespace Nullref.Inflation.AdminApi;

/// <summary>The host of the platform administrator's statistics. It is separate from the mobile API, with its own port, signing key and sign-in, and it only reads the database.</summary>
public sealed class Startup
{
    private const int MinSigningKeyBytes = 32;

    private readonly IWebHostEnvironment _environment;
    private ForwardedHeadersOptions? _forwardedHeaders;

    public Startup(IConfiguration configuration, IWebHostEnvironment environment)
    {
        Configuration = configuration;
        _environment = environment;
    }

    private IConfiguration Configuration { get; }

    public void ConfigureServices(IServiceCollection services)
    {
        services.AddControllers()
            .AddJsonOptions(x =>
            {
                x.JsonSerializerOptions.Converters.Add(new JsonStringEnumConverter());
                x.JsonSerializerOptions.ConfigureForNodaTime(DateTimeZoneProviders.Tzdb);
            })
            .AddMvcOptions(x =>
            {
                x.ModelBinderProviders.Insert(0, new NodaTimeModelBinderProvider());

                // NodaTime values are single values, not objects whose members are validated.
                x.ModelMetadataDetailsProviders.Add(new SuppressChildValidationMetadataProvider(typeof(LocalDateTime)));
                x.ModelMetadataDetailsProviders.Add(new SuppressChildValidationMetadataProvider(typeof(LocalDate)));
            })
            .ConfigureApiBehaviorOptions(x => x.InvalidModelStateResponseFactory = ValidationErrors.InvalidModelState);

        // Brotli or gzip for text answers. Pictures, archives and apps are not on the list, so they are sent as they are.
        // HTTPS too: the callers send a bearer token, not a cookie, so no other site can make them ask.
        services.AddResponseCompression(options =>
        {
            options.EnableForHttps = true;
            options.Providers.Add<BrotliCompressionProvider>();
            options.Providers.Add<GzipCompressionProvider>();
            options.MimeTypes = ResponseCompressionDefaults.MimeTypes.Concat(["application/problem+json", "image/svg+xml"]);
        });
        services.Configure<BrotliCompressionProviderOptions>(options => options.Level = CompressionLevel.Fastest);
        services.Configure<GzipCompressionProviderOptions>(options => options.Level = CompressionLevel.Fastest);

        services.AddScoped<IContextStartup>(_ => new ContextStartup(null));

        var connectionString = Configuration.GetRequiredValue("ConnectionStrings:Default");
        services.AddDbContext<DataContext>((sp, options) => options.UseInflationNpgsql(connectionString, sp.GetRequiredService<ILoggerFactory>()));

        services.AddSingleton<IDateService, DateService>();
        services.AddScoped<UserContextModel>();
        services.AddScoped<IUserContextService>(sp => sp.GetRequiredService<UserContextModel>());

        Configuration.GetRequiredValue("Jwt:SigningKey");
        var jwtSettings = Configuration.GetSection("Jwt").Get<JwtSettings>() ?? new JwtSettings();
        if (Encoding.UTF8.GetByteCount(jwtSettings.SigningKey) < MinSigningKeyBytes)
        {
            throw new InvalidOperationException($"Jwt:SigningKey must be at least {MinSigningKeyBytes} bytes. Set it in appsettings.development.json or the Jwt__SigningKey environment variable. Use a different key from the mobile API's.");
        }

        services.AddSingleton(jwtSettings);

        var adminSettings = Configuration.GetSection("Admin").Get<AdminSettings>() ?? new AdminSettings();
        if (adminSettings.Password.Length is > 0 and < AdminSettings.MinPasswordLength)
        {
            throw new InvalidOperationException($"Admin:Password must be at least {AdminSettings.MinPasswordLength} characters, or empty to turn sign-in off.");
        }

        services.AddSingleton(adminSettings);

        // The shared service assembly is registered whole, so the settings its other services are built with must exist. Nothing here calls the label reader.
        services.AddSingleton(new AnthropicSettings());

        // The failures page shows the photos the phone API kept. Only reads: in production the folder is the phone API's photo volume mounted read-only, and with no path set the photos are simply not found.
        services.AddSingleton(Configuration.GetSection("PhotoStorage").Get<PhotoStorageSettings>() ?? new PhotoStorageSettings());

        services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
            .AddJwtBearer(options =>
            {
                options.TokenValidationParameters = new TokenValidationParameters
                {
                    ValidateIssuer = true,
                    ValidIssuer = jwtSettings.Issuer,
                    ValidateAudience = true,
                    ValidAudience = jwtSettings.Audience,
                    ValidateIssuerSigningKey = true,
                    RequireSignedTokens = true,
                    RequireExpirationTime = true,

                    // Only what CreateAdminToken signs with, so a token cannot pick a weaker algorithm.
                    ValidAlgorithms = [SecurityAlgorithms.HmacSha256],
                    IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtSettings.SigningKey)),
                    ValidateLifetime = true,
                    ClockSkew = TimeSpan.FromMinutes(1),
                };
            });

        // Every [Authorize] in this host means the administrator.
        services.AddAuthorization(options => options.DefaultPolicy = new AuthorizationPolicyBuilder(JwtBearerDefaults.AuthenticationScheme)
            .RequireAuthenticatedUser()
            .RequireRole(AdminSettings.Role)
            .Build());

        var origins = Configuration.GetSection("Cors:Origins").Get<string[]>() ?? [];
        CheckInternetFacingSettings(origins);
        services.AddCors(options => options.AddDefaultPolicy(policy => policy.WithOrigins(origins).AllowAnyHeader().WithMethods("GET", "POST")));

        services.InstallServicesAllAssemblies(Configuration, Assembly.GetExecutingAssembly()
            .ToAssemblies()
            .Include<StatisticsService>()
            .Include<ProductService>()
            .Include<ServiceInstallerBase>());
    }

    /// <summary>
    /// Refuses settings that would be safe on a developer's PC and not on the internet. The development
    /// environment is left alone, because the dashboard there is http://localhost.
    /// </summary>
    private void CheckInternetFacingSettings(string[] origins)
    {
        if (origins.Any(x => x.Trim() == "*"))
        {
            throw new InvalidOperationException("Cors:Origins must list the dashboard's own origin, never *.");
        }

        var forwarded = Configuration.GetSection("ForwardedHeaders");
        if (forwarded.GetValue<bool>("Enabled"))
        {
            // Only the proxies named here may say who the caller is. Anyone else's header is ignored, so a caller cannot choose the address the rate limiter counts.
            _forwardedHeaders = new ForwardedHeadersOptions { ForwardedHeaders = ForwardedHeaders.XForwardedFor | ForwardedHeaders.XForwardedProto, ForwardLimit = 1 };
            foreach (var proxy in forwarded.GetSection("KnownProxies").Get<string[]>() ?? [])
            {
                _forwardedHeaders.KnownProxies.Add(IPAddress.Parse(proxy));
            }

            foreach (var network in forwarded.GetSection("KnownNetworks").Get<string[]>() ?? [])
            {
                var parts = network.Split('/');
                _forwardedHeaders.KnownIPNetworks.Add(new System.Net.IPNetwork(IPAddress.Parse(parts[0]), int.Parse(parts[1], CultureInfo.InvariantCulture)));
            }
        }

        if (_environment.IsDevelopment())
        {
            return;
        }

        if (origins.Any(x => !x.StartsWith("https://", StringComparison.OrdinalIgnoreCase)))
        {
            throw new InvalidOperationException("Cors:Origins must be https:// addresses outside development.");
        }

        if (Configuration["AllowedHosts"] is null or "*" or "")
        {
            Log.Warning("AllowedHosts is * : set it to the admin site's host name so that requests for any other name are refused");
        }

        if (_forwardedHeaders is null)
        {
            Log.Warning("ForwardedHeaders:Enabled is off. Behind a proxy every caller then shares the proxy's address, and the sign-in limit locks everybody out together");
        }
    }

    public void Configure(WebApplication app)
    {
        // First, so that the rate limiter, the logs and HSTS see the caller's own address and scheme, not the proxy's.
        if (_forwardedHeaders is not null)
        {
            app.UseForwardedHeaders(_forwardedHeaders);
        }

        app.UseSerilogRequestLogging();

        // Before anything that writes an answer.
        app.UseResponseCompression();

        if (_environment.IsDevelopment())
        {
            app.UseSwagger(c => c.RouteTemplate = "api/swagger/{documentName}/swagger.json");
            app.UseSwaggerUI(c =>
            {
                c.RoutePrefix = "api/swagger";
                c.SwaggerEndpoint("v1/swagger.json", "Price Scout Admin API");
            });

            // Before the exception handler, so that the page only sees what the handler rethrows.
            app.UseDeveloperExceptionPage();
        }
        else
        {
            app.UseHsts();
        }

        app.ConfigureExceptionHandler();
        app.UseSecurityHeaders();
        app.UseCors();
        app.UseRateLimiter();
        app.UseAuthentication();
        app.UseAuthorization();
        app.MapControllers();
        app.MapHealthEndpoints();
    }
}
