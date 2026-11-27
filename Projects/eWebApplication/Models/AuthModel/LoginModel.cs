using System.ComponentModel.DataAnnotations;

namespace eShopWebApplication.Models.AuthModel
{
    public class LoginModel
    { 
        public string userName { get; set; }
         
        public string password { get; set; }

        public string newPassword { get; set; }
    }
}
