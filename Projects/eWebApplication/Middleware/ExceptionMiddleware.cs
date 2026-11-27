
namespace eShopWebApplication.Middleware
{


    public class ExceptionMiddleware : IMiddleware
    {
        private readonly ILogger<ExceptionMiddleware> _logger;
        public ExceptionMiddleware(ILogger<ExceptionMiddleware> logger)
        {
            _logger = logger;
        }

        public async  Task InvokeAsync(HttpContext context, RequestDelegate next)
        {
            _logger.LogInformation("Start ExceptionMiddleware.");

            try
            {
                 
                //TODO : proces ssomething and
                await next(context);
                //then call next action
               
            }
            catch (Exception ex)
            {
                context.Response.StatusCode = 500;
                _logger.LogCritical("Error occured and catch in Middleware.");
            }
            finally
            {
                _logger.LogInformation("End ExceptionMiddleware.");
            }
        }
    }
}
