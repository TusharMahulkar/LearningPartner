using Microsoft.Extensions.Caching.Memory;
using System.Collections.Concurrent;

public class CacheService  
{
    private readonly IMemoryCache _cache;
    private static readonly ConcurrentDictionary<string, object>_locks = new();
    private static readonly TimeSpan _defaultExpiration = TimeSpan.FromMinutes(30);

    public CacheService(IMemoryCache cache)
    {
        _cache = cache;
    }

    private object GetLock(string key)
    {
        return _locks.GetOrAdd(key, _ => new object());
    }

    // Insert only if the key does not exist
    public bool Insert<T>( string key, T value, TimeSpan? expiration = null)
    {
        lock (GetLock(key))
        {
            if (_cache.TryGetValue(key, out _))
                return false;

            _cache.Set(key,value,expiration ?? _defaultExpiration);

            return true;
        }
    }

    // Get cached value
    public T? Get<T>(string key)
    {
        return _cache.TryGetValue<T>(key, out var value)? value: default;
    }

    // Try to get cached value
    public bool TryGet<T>(string key, out T? value)
    {
        return _cache.TryGetValue<T>(key, out value);
    }

    // Update only if the key exists
    public bool Update<T>(string key,Func<T, T> updateFunc,TimeSpan? expiration = null)
    {
        lock (GetLock(key))
        {
            if (!_cache.TryGetValue<T>(key, out var existingValue))
                return false;

            var updatedValue = updateFunc(existingValue!);
            _cache.Set(key,updatedValue,expiration ?? _defaultExpiration);
            return true;
        }
    }

    // Insert or replace the existing value
    public void Set<T>(string key,T value,TimeSpan? expiration = null)
    {
        lock (GetLock(key))
        {
            _cache.Set(key,value,expiration ?? _defaultExpiration);
        }
    }

    // Get existing value or create a new value
    public T GetOrCreate<T>( string key, Func<T> factory, TimeSpan? expiration = null)
    {
        if (_cache.TryGetValue<T>(key, out var value))
            return value!;

        lock (GetLock(key))
        {
            // Double-check locking
            if (_cache.TryGetValue<T>(key, out value))
                return value!;

            value = factory();

            _cache.Set( key,value,expiration ?? _defaultExpiration);

            return value;
        }
    }

    // Remove cache entry
    public void Remove(string key)
    {
        lock (GetLock(key))
        {
            _cache.Remove(key);
        }
    }

    // Check whether the key exists
    public bool Exists(string key)
    {
        return _cache.TryGetValue(key, out _);
    }

}