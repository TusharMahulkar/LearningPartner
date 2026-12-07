using eShopWebApplication.Models.AuthModel;
using eShopWebApplication.Services.IServiceInterface;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace eShopWebApplication.Controllers
{
     
    [Route("api/[controller]")]
    [ApiController]
    public class AuthController : ControllerBase
    {
        public IAuthInterface _autService { get; set; }
        public AuthController(IAuthInterface authService)
        {
            _autService = authService;
        }

        [AllowAnonymous]
        [HttpPost("Login")]
        public async Task<IActionResult> UserLogin(LoginModel model)
        {                     
            var response = await _autService.ValidateUser(model);
            if(response.IsLoggedInSuccess)
                    return Ok(response);
            else
                return BadRequest(response);
        }


        [Authorize]         
        [HttpPost("passwordReset")]
        public void ResetPassword(LoginModel loginModel)
        {

        }


        [AllowAnonymous]
        [HttpPost("SigneUp")]
        public async Task<bool> SignUp(UserModel userModel)
        {
           var result = await _autService.CreateUser(userModel);
            return result;
        }

    }
}
