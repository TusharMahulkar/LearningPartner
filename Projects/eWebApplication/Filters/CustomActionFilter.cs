using Microsoft.AspNetCore.Mvc.Filters;

namespace eShopWebApplication.Filters
{
    public class CustomActionFilter : IActionFilter
    {
        private readonly ILogger<CustomActionFilter> _logger;

        public CustomActionFilter(ILogger<CustomActionFilter> logger)
        {
            _logger = logger;
        }
        public void OnActionExecuting(ActionExecutingContext context)
        {
            _logger.LogInformation("CustomActionFilter - calling Executing action.");
        }


        public void OnActionExecuted(ActionExecutedContext context)
        {
            _logger.LogInformation("CustomActionFilter - calling Executed action.");
        }
    }


}
