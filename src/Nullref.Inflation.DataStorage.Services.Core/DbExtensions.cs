using System.Linq.Expressions;
using Microsoft.EntityFrameworkCore.Infrastructure;

namespace Nullref.Inflation.DataStorage.Services.Core;

public static class DbExtensions
{
    private const string EscapeCharacter = "\\";

    /// <summary>Deterministic, so <c>ILIKE</c> accepts it, and unlike <c>"C"</c> it folds the case of letters outside ASCII.</summary>
    private const string SearchCollation = "und-x-icu";

    /// <summary>
    /// Case-insensitive "contains", OR'd across string columns. The columns use a non-deterministic collation, which PostgreSQL refuses to <c>ILIKE</c>, so each is re-collated to <see cref="SearchCollation"/> for the comparison. The in-memory test provider can translate neither call and uses an ordinal ignore-case <c>Contains</c>.
    /// </summary>
    public static IQueryable<T> WhereContainsCi<T>(this IQueryable<T> source, DatabaseFacade database, string? term, params Expression<Func<T, string?>>[] selectors)
    {
        if (string.IsNullOrWhiteSpace(term))
        {
            return source;
        }

        var parameter = Expression.Parameter(typeof(T), "x");
        var isRelational = database.IsRelational();
        var pattern = $"%{term.Replace(EscapeCharacter, EscapeCharacter + EscapeCharacter).Replace("%", EscapeCharacter + "%").Replace("_", EscapeCharacter + "_")}%";

        Expression? body = null;
        foreach (var selector in selectors)
        {
            var member = new ParameterReplacer(selector.Parameters[0], parameter).Visit(selector.Body)!;
            Expression match;
            if (isRelational)
            {
                var collated = Expression.Call(typeof(RelationalDbFunctionsExtensions), nameof(RelationalDbFunctionsExtensions.Collate), [typeof(string)], Expression.Constant(EF.Functions), member, Expression.Constant(SearchCollation));
                match = Expression.Call(typeof(NpgsqlDbFunctionsExtensions), nameof(NpgsqlDbFunctionsExtensions.ILike), Type.EmptyTypes, Expression.Constant(EF.Functions), collated, Expression.Constant(pattern), Expression.Constant(EscapeCharacter));
            }
            else
            {
                var contains = typeof(string).GetMethod(nameof(string.Contains), [typeof(string), typeof(StringComparison)])!;
                match = Expression.Call(member, contains, Expression.Constant(term), Expression.Constant(StringComparison.OrdinalIgnoreCase));
            }

            var clause = Expression.AndAlso(Expression.NotEqual(member, Expression.Constant(null, typeof(string))), match);
            body = body is null ? clause : Expression.OrElse(body, clause);
        }

        return body is null ? source : source.Where(Expression.Lambda<Func<T, bool>>(body, parameter));
    }

    private sealed class ParameterReplacer : ExpressionVisitor
    {
        private readonly ParameterExpression _from;
        private readonly ParameterExpression _to;

        public ParameterReplacer(ParameterExpression from, ParameterExpression to)
        {
            _from = from;
            _to = to;
        }

        protected override Expression VisitParameter(ParameterExpression node) => node == _from ? _to : base.VisitParameter(node);
    }
}
