using eShopWebApplication.Models.AuthModel;

namespace eShopWebApplication.Services.IServiceInterface
{
    public interface IAuthInterface
    {
        Task<LoginResponse> ValidateUser(LoginModel userModel);
        Task<bool> CreateUser(UserModel model);
    }
}
