using SQLDataLayer.DataModel;

namespace eShopWebApplication.Models.AuthModel
{
    public class LoginResponse
    {
        public User UserDetails { get; set; }
        public LoginResponse(User _userData, bool _loggedinSuccess, string _message)
        {
            UserDetails = _userData;            
            IsLoggedInSuccess = _loggedinSuccess;
            message = _message;
        }

        public bool IsLoggedInSuccess { get; set; }
        public string AccessToken { get; set; }       

        public string message { get; set; }
    }
}
