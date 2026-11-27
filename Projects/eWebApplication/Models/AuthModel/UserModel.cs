using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace eShopWebApplication.Models.AuthModel
{
    public class UserModel
    {
        public string UserName { get; set; } = null!;
        public string FullName { get; set; } = null!;
        public string password { get; set; } = null!;
        public bool IsActive { get; set; }

        public int roleId { get; set; }
    }
}
