using Nullref.Inflation.DataStorage.Services.Core.Features.Kroger.Services;
using System.Globalization;
using System.IO.Compression;
using System.Net;
using System.Reflection;
using System.Text;
using System.Text.Json.Serialization;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.HttpOverrides;
using Microsoft.AspNetCore.Mvc.ModelBinding;
using Microsoft.AspNetCore.ResponseCompression;
using Microsoft.IdentityModel.Tokens;
using NodaTime;
using NodaTime.Serialization.SystemTextJson;
using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Utilities;
using Nullref.Inflation.RestApi.Controllers;
using Nullref.Inflation.RestApi.Exceptions;
using Nullref.Inflation.RestApi.HostedServices;
using Nullref.Inflation.RestApi.Middleware;
using Nullref.Inflation.RestApi.ModelBinders;
using Serilog;

[assembly: ApiConventionType(typeof(DefaultApiResponses))]

namespace Nullref.Inflation.RestApi;

public sealed class Startup
{
    private const int MinSigningKeyBytes = 32;

    private readonly IWebHostEnvironment _environment;

    public Startup(IConfiguration configuration, IWebHostEnvironment environment)
    {
        Configuration = configuration;
        _environment = environment;
    }

    private ForwardedHeadersOptions? _forwardedHeaders;

    private IConfiguration Configuration { get; }

    public void ConfigureServices(IServiceCollection services)
    {
        _forwardedHeaders = ReadForwardedHeaders();

        services.AddControllers()
            .AddJsonOptions(x =>
            {
                x.JsonSerializerOptions.Converters.Add(new JsonStringEnumConverter());
                x.JsonSerializerOptions.ConfigureForNodaTime(DateTimeZoneProviders.Tzdb);
            })
            .AddMvcOptions(x =>
            {
                x.ModelBinderProviders.Insert(0, new NodaTimeModelBinderProvider());
                x.ModelBinderProviders.Insert(0, new InvariantDecimalModelBinderProvider());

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

        // The schema is applied by the migrations project; the API never migrates.
        var connectionString = Configuration.GetRequiredValue("ConnectionStrings:Default");
        services.AddDbContext<DataContext>((sp, options) => options.UseInflationNpgsql(connectionString, sp.GetRequiredService<ILoggerFactory>()));

        services.AddSingleton<IDateService, DateService>();

        // One caller context per request, reachable under both of its shapes: UserContextMiddleware writes the id on the instance every service of that request reads.
        services.AddScoped<UserContextModel>();
        services.AddScoped<IUserContextService>(sp => sp.GetRequiredService<UserContextModel>());

        Configuration.GetRequiredValue("Jwt:SigningKey");
        var jwtSettings = Configuration.GetSection("Jwt").Get<JwtSettings>() ?? new JwtSettings();
        if (Encoding.UTF8.GetByteCount(jwtSettings.SigningKey) < MinSigningKeyBytes)
        {
            throw new InvalidOperationException($"Jwt:SigningKey must be at least {MinSigningKeyBytes} bytes. Set it in appsettings.development.json or the Jwt__SigningKey environment variable.");
        }

        services.AddSingleton(jwtSettings);
        services.AddSingleton(Configuration.GetSection("Anthropic").Get<AnthropicSettings>() ?? new AnthropicSettings());
        services.AddSingleton(Configuration.GetSection(DeepSeekSettings.SectionKey).Get<DeepSeekSettings>() ?? new DeepSeekSettings());
        services.AddSingleton(Configuration.GetSection(OpenRouterSettings.SectionKey).Get<OpenRouterSettings>() ?? new OpenRouterSettings());
        services.AddSingleton(Configuration.GetSection("LabelReading").Get<LabelReadingSettings>() ?? new LabelReadingSettings());

        var photoSettings = Configuration.GetSection("PhotoStorage").Get<PhotoStorageSettings>() ?? new PhotoStorageSettings();
        photoSettings.RootPath = Path.GetFullPath(photoSettings.RootPath, _environment.ContentRootPath);
        services.AddSingleton(photoSettings);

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
                    IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtSettings.SigningKey)),
                    ValidateLifetime = true,
                    ClockSkew = TimeSpan.FromMinutes(1),
                };
            });
        services.AddAuthorization();

        services.AddSingleton(Configuration.GetSection(DeviceRegistrationSettings.SectionKey).Get<DeviceRegistrationSettings>() ?? new DeviceRegistrationSettings());
        services.AddSingleton<DeviceRegistrationLimiter>();
        services.AddSingleton(Configuration.GetSection(CaptureSettings.SectionKey).Get<CaptureSettings>() ?? new CaptureSettings());
        services.AddSingleton(Configuration.GetSection(TagBarcodeSettings.SectionKey).Get<TagBarcodeSettings>() ?? new TagBarcodeSettings());
        services.AddSingleton(Configuration.GetSection(CodeLookupSettings.SectionKey).Get<CodeLookupSettings>() ?? new CodeLookupSettings());

        services.AddSingleton(Configuration.GetSection(KrogerSettings.SectionKey).Get<KrogerSettings>() ?? new KrogerSettings());
        services.AddSingleton<IKrogerProducts, KrogerProducts>();

        var processing = Configuration.GetSection("CaptureProcessing").Get<CaptureProcessingSettings>() ?? new CaptureProcessingSettings();
        services.AddSingleton(processing);
        if (processing.Enabled)
        {
            services.AddHostedService<CaptureProcessorWorker>();
            services.AddHostedService<StoreScanCountWorker>();
            services.AddHostedService<RegistrationAddressWorker>();
        }

        // Attribute discovery (services, installers, MediatR handlers) only sees the assemblies named here.
        services.InstallServicesAllAssemblies(Configuration, Assembly.GetExecutingAssembly()
            .ToAssemblies()
            .Include<AuthService>()
            .Include<ServiceInstallerBase>());
    }

    /// <summary>
    /// Only the proxies named in <c>ForwardedHeaders</c> may say who the caller is (X-Forwarded-For). Anyone else's header is ignored, so a caller cannot choose the address the rate limits count.
    /// Behind Caddy the proxy's network is listed; without it every caller shares the proxy's address and one limit.
    /// <c>ASPNETCORE_FORWARDEDHEADERS_ENABLED</c> does nothing here: StandardConfig drops the host's own settings.
    /// </summary>
    private ForwardedHeadersOptions? ReadForwardedHeaders()
    {
        var forwarded = Configuration.GetSection("ForwardedHeaders");
        if (!forwarded.GetValue<bool>("Enabled"))
        {
            if (!_environment.IsDevelopment())
            {
                Log.Warning("ForwardedHeaders:Enabled is off. Behind a proxy every caller shares the proxy's address, and the rate limits then count everybody together");
            }

            return null;
        }

        var options = new ForwardedHeadersOptions { ForwardedHeaders = ForwardedHeaders.XForwardedFor | ForwardedHeaders.XForwardedProto, ForwardLimit = 1 };
        foreach (var proxy in forwarded.GetSection("KnownProxies").Get<string[]>() ?? [])
        {
            options.KnownProxies.Add(IPAddress.Parse(proxy));
        }

        foreach (var network in forwarded.GetSection("KnownNetworks").Get<string[]>() ?? [])
        {
            var parts = network.Split('/');
            options.KnownIPNetworks.Add(new System.Net.IPNetwork(IPAddress.Parse(parts[0]), int.Parse(parts[1], CultureInfo.InvariantCulture)));
        }

        return options;
    }

    public void Configure(WebApplication app)
    {
        // First, so that the rate limiter, the logs and the registration record see the caller's own address and scheme, not the proxy's.
        if (_forwardedHeaders is not null)
        {
            app.UseForwardedHeaders(_forwardedHeaders);
        }

        app.UseSerilogRequestLogging();

        // Before anything that writes an answer.
        app.UseResponseCompression();

        // Before anything that writes an answer.
        app.UseResponseCompression();

        if (_environment.IsDevelopment())
        {
            app.UseSwagger(c => c.RouteTemplate = "api/swagger/{documentName}/swagger.json");
            app.UseSwaggerUI(c =>
            {
                c.RoutePrefix = "api/swagger";
                c.SwaggerEndpoint("v1/swagger.json", "Price Scout API");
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
        app.UseRateLimiter();
        // The public privacy page, readable without a token.
        app.UseStaticFiles();
        app.UseAppCompatibility();
        app.UseAuthentication();
        app.UseAuthorization();

        // After UseAuthentication, or HttpContext.User carries no claims yet.
        app.UseUserContext();
        app.UseKnownDevice();

        app.MapControllers();
        app.MapHealthEndpoints();
        app.MapVersionEndpoint();
        app.MapCompatibilityEndpoint();
    }
}
