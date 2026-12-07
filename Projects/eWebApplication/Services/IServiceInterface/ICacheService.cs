namespace eShopWebApplication.Services.IServiceInterface
{
    public interface ICacheService
    {
        bool Insert<T>( string key, T value, TimeSpan? expiration = null);
        T? Get<T>(string key);
        bool TryGet<T>(string key, out T? value);
        bool Update<T>( string key, Func<T, T> updateFunc, TimeSpan? expiration = null);
        void Set<T>( string key, T value, TimeSpan? expiration = null);
        T GetOrCreate<T>( string key, Func<T> factory, TimeSpan? expiration = null);
        void Remove(string key);
        bool Exists(string key);
    }
}
