using eShopWebApplication.Models;
using eShopWebApplication.Services;
using eShopWebApplication.Services.IServiceInterface;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Caching.Memory;

namespace eShopWebApplication.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class OrderController : ControllerBase
    {
        private IOrderService _orderService;
        private IMemoryCache _cache;
        public OrderController(IOrderService orderService, IMemoryCache cache)
        {
            _orderService = orderService;
            _cache = cache;
        }


        [HttpGet("CustomerProducts")]
        public IActionResult GetCustomerProducts()
        {
            var productResult = _cache.TryGetValue("products", out List<ProductModel> cacheProducts);
            return Ok(productResult);
        }




        [HttpPost("Create")]
        public void CreateOrder(OrderModel orderData)
        {
          


            _orderService.CreateOrder(orderData);
        }
    }
}
