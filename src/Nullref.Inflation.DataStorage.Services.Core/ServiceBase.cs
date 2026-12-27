namespace Nullref.Inflation.DataStorage.Services.Core;

public interface IServiceConfiguration
{
    DataContext Context { get; }
    ILoggerFactory LoggerFactory { get; }
    IUserContextService UserContextService { get; }
    IDateService DateService { get; }
}

[ScopedLifetime]
public class ServiceConfiguration : IServiceConfiguration
{
    private readonly DataContext _context;
    private readonly ILoggerFactory _loggerFactory;
    private readonly IUserContextService _userContextService;
    private readonly IDateService _dateService;

    public ServiceConfiguration(DataContext context, ILoggerFactory loggerFactory, IUserContextService userContextService, IDateService dateService)
    {
        _context = context.ThrowIfArgumentNull();
        _loggerFactory = loggerFactory.ThrowIfArgumentNull();
        _userContextService = userContextService.ThrowIfArgumentNull();
        _dateService = dateService.ThrowIfArgumentNull();
    }

    public DataContext Context => _context;
    public ILoggerFactory LoggerFactory => _loggerFactory;
    public IUserContextService UserContextService => _userContextService;
    public IDateService DateService => _dateService;
}

/// <summary>The base every data service derives from. The calling contributor is <c>_userContextService.UserId</c>; no service takes a caller id as a parameter.</summary>
public abstract class ServiceBase : LoggerContainer
{
    protected readonly IServiceConfiguration _serviceConfiguration;
    protected readonly DataContext _context;
    protected readonly IUserContextService _userContextService;

    protected ServiceBase(IServiceConfiguration serviceConfiguration)
        : base(serviceConfiguration.ThrowIfArgumentNull().LoggerFactory)
    {
        _serviceConfiguration = serviceConfiguration;
        _context = serviceConfiguration.Context;
        _userContextService = serviceConfiguration.UserContextService;
    }

    protected DateTime CurrentDate => _serviceConfiguration.DateService.CurrentDate;

    /// <summary>The caller's id, required to be a registered contributor that is not blocked. Checked on every write, so blocking takes effect before the token expires.</summary>
    protected async Task<Guid> GetCallerContributorId()
    {
        var userId = _userContextService.UserId;
        var contributor = await _context.Contributor.AsNoTracking()
            .Where(x => x.Id == userId)
            .Select(x => new { x.IsBlocked })
            .FirstOrDefaultAsync();

        if (contributor is null)
        {
            throw new UnauthorizedException();
        }

        return contributor.IsBlocked ? throw new ForbiddenException() : userId;
    }
}

[ScopedLifetime]
public class UserContextModel : BaseUserContextService
{
    public override bool HasUserValue => UserId != Guid.Empty;
}
