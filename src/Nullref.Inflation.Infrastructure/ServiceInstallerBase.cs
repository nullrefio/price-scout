using System.Diagnostics.CodeAnalysis;
using System.Reflection;
using Microsoft.Extensions.DependencyInjection;
using Nullref.Common.DependencyInjection;

namespace Nullref.Inflation.Infrastructure;

/// <summary>
/// Base for every <c>ServiceInstallers/*Installer.cs</c>. Installers are discovered and created by
/// <c>InstallServicesAllAssemblies</c>, so they have a parameterless constructor only.
/// </summary>
[ExcludeFromCodeCoverage]
public abstract class ServiceInstallerBase : IServiceInstaller
{
    public void InstallServices(IServiceCollection services, IConfiguration configuration, params Assembly[] assemblies)
        => InstallServices(services, configuration, new Dictionary<string, string>(), assemblies);

    public abstract void InstallServices(IServiceCollection services, IConfiguration configuration, Dictionary<string, string> bag, params Assembly[] assemblies);
}
