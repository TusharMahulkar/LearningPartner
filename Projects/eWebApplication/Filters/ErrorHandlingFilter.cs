using Microsoft.AspNetCore.Mvc.Filters;

namespace eShopWebApplication.Filters
{
    public class ErrorHandlingFilter : IExceptionFilter 
    {
        private readonly ILogger<ErrorHandlingFilter> _logger;
        public ErrorHandlingFilter(ILogger<ErrorHandlingFilter> logger)
        {
            _logger = logger;
        }
        public void OnException(ExceptionContext context)
        {
            _logger.LogInformation($"Exception Occured : Exception Filter called - ErrorHandlingFilter - {context.Exception} and StackTrace {context.Exception.StackTrace}");
        }
    }


    //public class CustomAuthorizaitionFiflter : IAuthorizationFilter
    //{
    //    //public void OnAuthorization(AuthorizationFilterContext context)
    //    //{
    //    //    throw new NotImplementedException();
    //    //}
    //}
}
