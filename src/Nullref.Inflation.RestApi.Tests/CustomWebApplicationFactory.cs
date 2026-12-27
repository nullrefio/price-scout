using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Testing;
using Microsoft.AspNetCore.TestHost;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.Extensions.DependencyInjection.Extensions;
using Nullref.Inflation.DataStorage;
using Nullref.Inflation.DataStorage.Services.Core.Features.Capture.Services;
using Nullref.Inflation.DataStorage.Services.Core.Features.Extraction.Services;
using Nullref.Inflation.DataStorage.Services.Core.Tests;

namespace Nullref.Inflation.RestApi.Tests;

/// <summary>The API over an in-memory database, a temporary photo folder and a fake extractor. The background worker is off; a test runs the processor itself.</summary>
public class CustomWebApplicationFactory : WebApplicationFactory<Program>
{
    private readonly string _database = Guid.NewGuid().ToString();

    public string PhotoFolder { get; } = Path.Combine(Path.GetTempPath(), "inflation-tests", Guid.NewGuid().ToString("N"));

    public FakeLabelExtractor Extractor { get; } = new();

    /// <summary>On, so that the pipeline tests run to the end. The hold for verification has its own tests.</summary>
    public bool AutoAccept { get; init; } = true;

    /// <summary>Uploads per second per address. Out of the way, except in the test of the limit itself.</summary>
    public int UploadPermitLimit { get; init; } = 100000;

    /// <summary>Requests per minute per address. Out of the way, except in the tests of the limit itself.</summary>
    public int PermitLimit { get; init; } = 100000;

    /// <summary>Requests per second for everybody together.</summary>
    public int GlobalPermitLimit { get; init; } = 100000;

    /// <summary>New devices per minute per address.</summary>
    public int RegistrationPermitLimit { get; init; } = 100000;

    /// <summary>Days the registering address is kept. Zero: not recorded.</summary>
    public int AddressRetentionDays { get; init; } = 30;

    /// <summary>On: the API trusts X-Forwarded-For from a proxy at <see cref="ProxyAddress"/>. The test server has no connection address, so one is given to every request.</summary>
    public bool ForwardedHeaders { get; init; }

    /// <summary>The address the requests appear to come from; the proxy, when <see cref="ForwardedHeaders"/> is on.</summary>
    public string ProxyAddress { get; init; } = "127.0.0.1";

    protected override void ConfigureWebHost(IWebHostBuilder builder)
    {
        builder.UseEnvironment("Development");
        builder.UseSetting("ConnectionStrings:Default", "Host=unused");
        builder.UseSetting("Jwt:SigningKey", new string('t', 48));
        builder.UseSetting("Anthropic:ApiKey", string.Empty);
        builder.UseSetting("PhotoStorage:RootPath", PhotoFolder);
        builder.UseSetting("CaptureProcessing:Enabled", "false");
        builder.UseSetting("Capture:AutoAccept", AutoAccept ? "true" : "false");
        builder.UseSetting("RateLimiting:PermitLimit", PermitLimit.ToString());
        builder.UseSetting("RateLimiting:GlobalPermitLimit", GlobalPermitLimit.ToString());
        builder.UseSetting("DeviceRegistration:PermitLimit", RegistrationPermitLimit.ToString());
        builder.UseSetting("DeviceRegistration:AddressRetentionDays", AddressRetentionDays.ToString());
        if (ForwardedHeaders)
        {
            builder.UseSetting("ForwardedHeaders:Enabled", "true");
            builder.UseSetting("ForwardedHeaders:KnownProxies:0", "127.0.0.1");
        }
        builder.UseSetting("RateLimiting:CredentialPermitLimit", "100000");
        builder.UseSetting("RateLimiting:UploadPermitLimit", UploadPermitLimit.ToString());
        builder.ConfigureTestServices(services =>
        {
            services.RemoveAll<IDbContextOptionsConfiguration<DataContext>>();
            services.RemoveAll<DbContextOptions<DataContext>>();
            services.AddDbContext<DataContext>(options => options.UseInMemoryDatabase(_database));
            if (ForwardedHeaders)
            {
                services.AddSingleton<IStartupFilter>(new ConnectionAddressFilter(IPAddress.Parse(ProxyAddress)));
            }

            services.RemoveAll<ILabelExtractor>();
            services.AddSingleton<ILabelExtractor>(Extractor);
        });
    }

    public async Task ProcessPending()
    {
        List<Guid> due;
        using (var scope = Services.CreateScope())
        {
            due = await scope.ServiceProvider.GetRequiredService<ICaptureProcessorService>().GetDue();
        }

        foreach (var captureId in due)
        {
            using var scope = Services.CreateScope();
            await scope.ServiceProvider.GetRequiredService<ICaptureProcessorService>().Process(captureId);
        }
    }

    protected override void Dispose(bool disposing)
    {
        base.Dispose(disposing);
        if (Directory.Exists(PhotoFolder))
        {
            Directory.Delete(PhotoFolder, recursive: true);
        }
    }
}

/// <summary>The test server has no peer address. This gives every request one, before anything else runs, as a real connection would have.</summary>
internal sealed class ConnectionAddressFilter : IStartupFilter
{
    private readonly IPAddress _address;

    public ConnectionAddressFilter(IPAddress address) => _address = address;

    public Action<IApplicationBuilder> Configure(Action<IApplicationBuilder> next) => app =>
    {
        app.Use((context, nextMiddleware) =>
        {
            context.Connection.RemoteIpAddress = _address;
            return nextMiddleware();
        });
        next(app);
    };
}
