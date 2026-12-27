global using System.Net;
global using System.Net.Http.Headers;
global using System.Net.Http.Json;
global using System.Text.Json;
global using Microsoft.EntityFrameworkCore;
global using Microsoft.Extensions.DependencyInjection;
global using Microsoft.Extensions.Logging.Abstractions;
global using NodaTime;
global using Nullref.Common.ModelBases;
global using Nullref.Common.ModelBases.Exceptions;
global using Nullref.EFCore.Extensions;
global using Nullref.Inflation.DataStorage;
global using Nullref.Inflation.DataStorage.Services.Core;
global using Nullref.Inflation.DataStorage.Services.Core.Tests;
global using Nullref.Inflation.Domain.Types;
global using Nullref.Inflation.Infrastructure;
global using DbEntity = Nullref.Inflation.DataStorage.Entity;
global using Xunit;

[assembly: System.Diagnostics.CodeAnalysis.ExcludeFromCodeCoverage]
[assembly: CollectionBehavior(DisableTestParallelization = true)]
