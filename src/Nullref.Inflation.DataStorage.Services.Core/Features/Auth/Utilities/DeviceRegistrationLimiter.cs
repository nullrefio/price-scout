using System.Collections.Concurrent;
using System.Net;
using System.Net.Sockets;

namespace Nullref.Inflation.DataStorage.Services.Core.Features.Auth.Utilities;

/// <summary>
/// Counts brand-new device registrations per internet address, in memory. One API process serves everybody, so memory is enough; a restart forgets, which only lets one more through.
/// An IPv6 address is counted by its /64: a phone is handed a whole /64 and can change the rest of the address at will.
/// </summary>
public sealed class DeviceRegistrationLimiter
{
    private readonly ConcurrentDictionary<string, Queue<DateTime>> _recent = new();
    private DateTime _lastSweep = DateTime.MinValue;

    /// <returns>True when the address may register one more device now. A permit is used up when true.</returns>
    public bool TryAcquire(string address, int permitLimit, TimeSpan window, DateTime now)
    {
        if (permitLimit <= 0)
        {
            return true;
        }

        Sweep(window, now);
        var queue = _recent.GetOrAdd(Key(address), _ => new Queue<DateTime>());
        lock (queue)
        {
            while (queue.Count > 0 && now - queue.Peek() >= window)
            {
                queue.Dequeue();
            }

            if (queue.Count >= permitLimit)
            {
                return false;
            }

            queue.Enqueue(now);
            return true;
        }
    }

    /// <summary>The key an address is counted under: the address itself, or the first 64 bits of an IPv6 one.</summary>
    public static string Key(string address)
    {
        if (!IPAddress.TryParse(address, out var ip))
        {
            return address;
        }

        if (ip.IsIPv4MappedToIPv6)
        {
            return ip.MapToIPv4().ToString();
        }

        if (ip.AddressFamily != AddressFamily.InterNetworkV6)
        {
            return ip.ToString();
        }

        var bytes = ip.GetAddressBytes();
        Array.Clear(bytes, 8, 8);
        return new IPAddress(bytes) + "/64";
    }

    // Forgets addresses that have been quiet for a window, once a minute, so the table cannot grow without end.
    private void Sweep(TimeSpan window, DateTime now)
    {
        if (now - _lastSweep < TimeSpan.FromMinutes(1))
        {
            return;
        }

        _lastSweep = now;
        foreach (var (key, queue) in _recent)
        {
            lock (queue)
            {
                while (queue.Count > 0 && now - queue.Peek() >= window)
                {
                    queue.Dequeue();
                }

                if (queue.Count == 0)
                {
                    _recent.TryRemove(key, out _);
                }
            }
        }
    }
}
