using System.Linq.Expressions;

namespace SQLDataLayer.Repository
{
    public interface IRepository<T> where T : class
    {
       Task<bool> AddItem(T item);

        bool BulkAddItems(List<T> items);

        public List<T> GetAll(Expression<Func<T, bool>>? filter = null);

        public T GetById(int id);
    }
}
