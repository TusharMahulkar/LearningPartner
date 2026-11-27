 
using Microsoft.EntityFrameworkCore;
using SQLDataLayer.DataModel;
using System.Linq.Expressions;
using static Microsoft.EntityFrameworkCore.DbLoggerCategory;

namespace SQLDataLayer.Repository
{
    public class Repository<T> : IRepository<T> where T : class
    {
        private eShopWebDB _dbContext;
        private DbSet<T> _dbset;

        public Repository(eShopWebDB dbObjectBydependncy)
        {
            _dbContext = dbObjectBydependncy;
            _dbset = dbObjectBydependncy.Set<T>();
        }

        public async Task<bool> AddItem(T item)
        {
            try
            {
                 _dbset.Add(item);
                 await _dbContext.SaveChangesAsync();
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
        }

        public bool BulkAddItems(List<T> items)
        {
            try
            {
                _dbset.AddRange(items);
                _dbContext.SaveChanges();
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
        }

        public List<T> GetAll(Expression<Func<T, bool>>? filter = null)
        {
            IQueryable<T> query = _dbContext.Set<T>();
            if (filter != null)
                query = query.Where(filter);

            return query.ToList();
        }

        public T? GetById(int id)
        {
            return _dbset.Find(id);
        }

    }
}
