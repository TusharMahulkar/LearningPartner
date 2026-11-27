using SQLDataLayer.DataModel;
using eShopWebApplication.Models;

namespace eShopWebApplication.Services.IServiceInterface
{
    public interface ICustomerService
    {
        public List<Customer> GetAllCustomers();

        public CustomerModel GetById(int id);

        public Task CreateCustomer(CustomerModel model);

    }
}
