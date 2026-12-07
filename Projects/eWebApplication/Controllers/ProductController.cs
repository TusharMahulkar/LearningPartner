using eShopWebApplication.Common;
using eShopWebApplication.Models;
using eShopWebApplication.Services.IServiceInterface;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Caching.Memory;

namespace eShopWebApplication.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ProductController : ControllerBase
    {
       //Varaible Declaration
        private IProductService _productService;
        private IMemoryCache _memoryCache;


        //Constructor with Dependency Injection 
        public ProductController(IProductService productService, IMemoryCache cache)
        {
            _productService = productService;
            _memoryCache = cache;
        }


        /// <summary>
        ///  api/Product/products >>> Get All products 
        /// </summary>
        /// <returns></returns>
        [HttpGet("products")]
        public IActionResult GetAllProducts()
        {
            List<ProductModel> cacheProducts;
            var isKeyFound = _memoryCache.TryGetValue("products", out cacheProducts);
            if(!isKeyFound)
            {
                cacheProducts = _productService.GetAllProducts();                
                _memoryCache.Set("products", cacheProducts);
            }

            return Ok(cacheProducts.apiSuccessResponse("Prouct data fetch successufully"));
        }













        [HttpPost("Create")]
        public List<ProductModel> CreateProduct(ProductModel model)
        {
            return null;
        }







        [HttpGet("productId")]
        public void GetById(int productId)
        {
            _productService.GetById(productId);
        }


    }
}
