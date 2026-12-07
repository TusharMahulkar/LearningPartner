using SQLDataLayer.DataModel;
using eShopWebApplication.Common;
using eShopWebApplication.Filters;
using eShopWebApplication.Models;
using eShopWebApplication.Services.IServiceInterface;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Authorization;

namespace eShopWebApplication.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
   // [ServiceFilter(typeof(ErrorHandlingFilter))]
    [ServiceFilter(typeof(CustomActionFilter))]
    public class CustomerController : ControllerBase
    {
        private ICustomerService _customerService;
        private ILogger<CustomerController> _customerLogger;

        public CustomerController(ICustomerService CustomerService, ILogger<CustomerController> logger)
        {
            _customerService = CustomerService;
            _customerLogger = logger;
        }

        
        [HttpGet("customers")]
        public IActionResult GetAllCustomer()
        {
            _customerLogger.LogInformation("Start GetAllCustomer ");

            List<Customer> result = new List<Customer>();

            _customerLogger.LogWarning("Inside the Try Catch GetAllCustomer ");

            result = _customerService.GetAllCustomers();

            _customerLogger.LogWarning($"Result fetch successfully with count {result.Count()} ");

            _customerLogger.LogInformation("End GetAllCustomer ");
            return Ok(result.apiSuccessResponse("Customer Fetch sucessully"));

            return BadRequest(result);
        }


        [NonAction]
        public void calculateAge()
        {

        }

        [Authorize(Roles = "1,4")]
        [HttpGet("{id}")]         
        public IActionResult GetCustomerById(int id)
        {
            _customerLogger.LogInformation("Started GetCustomerById");

            List<Customer> result = new List<Customer>();
            try
            {
                _customerLogger.LogWarning($"Calling method  GetCustomerById for customer id : {id}");
                var data = _customerService.GetById(id);
                if (data is not null)
                {
                    return Ok(data);
                }
                else
                {
                    return BadRequest(data.apiErrorResponse($"Customer with Id {id} not found", ""));
                }
            }
            catch (Exception ex)
            {
                return BadRequest();
            }
            finally
            {
                _customerLogger.LogInformation("End GetCustomerById");
            }
        }

        [Authorize(Roles = "1")]
        [HttpPost("create")]
        public async void CreateCustomer(CustomerModel model)
        {
            _customerService.CreateCustomer(model);
        }

    }
}
