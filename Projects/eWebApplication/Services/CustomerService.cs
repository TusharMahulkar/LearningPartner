using SQLDataLayer.DataModel;
using eShopWebApplication.Models;
using eShopWebApplication.Services.IServiceInterface;
using Microsoft.Extensions.Logging;
using SQLDataLayer.Repository;
using System.Collections.Generic;
using System.Reflection.Metadata.Ecma335;

namespace eShopWebApplication.Services
{
    public class CustomerService : ICustomerService
    {
        IRepository<Customer> _customerRepository;

        private ILogger<CustomerService> _CustomerServicelogger;

        public CustomerService(IRepository<Customer> customerRepository, ILogger<CustomerService> logger)
        {
            _customerRepository = customerRepository;
            _CustomerServicelogger = logger;
        }

        public List<Customer> GetAllCustomers()
        {
            try
            {
                List<Customer> result = new List<Customer>();
                _CustomerServicelogger.LogInformation("Started Get AllCustomer ");

                //throw new Exception("Test Critical exception");
                result = _customerRepository.GetAll();
                _CustomerServicelogger.LogInformation("End Get AllCustomer ");

                return result;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        public async Task CreateCustomer(CustomerModel model)
        {
            //Implement save logic
            Customer customer = new Customer();
            customer.CustomerId = model.CustomerId;
            customer.FirstName = model.FirstName;
            customer.LastName = model.LastName;
            customer.Email = model.Email;
            customer.CreatedBy = 1;
            customer.CreatedDate = System.DateTime.Now;

            await _customerRepository.AddItem(customer);
        }

        public CustomerModel GetById(int id)
        {
            var customerData = _customerRepository.GetById(id);

            if (customerData is not null)
            {
                CustomerModel model = new CustomerModel();

                model.CustomerId = customerData.CustomerId;
                model.FirstName = customerData.FirstName;
                model.LastName = customerData.LastName;
                model.Email = customerData.Email;

                return model;
            }

            return null;
        }

    }
}
