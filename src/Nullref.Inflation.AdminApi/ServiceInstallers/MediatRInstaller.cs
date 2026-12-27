using System.Reflection;

namespace Nullref.Inflation.AdminApi.ServiceInstallers;

/// <summary>Registers MediatR and every request handler in the discovered assemblies.</summary>
public class MediatRInstaller : ServiceInstallerBase
{
    public override void InstallServices(IServiceCollection services, IConfiguration configuration, Dictionary<string, string> bag, params Assembly[] assemblies)
        => services.AddMediatR(assemblies);
}
