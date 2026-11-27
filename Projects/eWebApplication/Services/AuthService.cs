using eShopWebApplication.Models.AuthModel;
using eShopWebApplication.Services.IServiceInterface;
using Microsoft.AspNetCore.Identity;
using Microsoft.IdentityModel.Tokens;
using SQLDataLayer.DataModel;
using SQLDataLayer.Repository;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;

namespace eShopWebApplication.Services
{
    public class AuthService : IAuthInterface
    {

        private readonly IConfiguration _configuration;
        private IRepository<User> _userRepository;
        private IRepository<UserRole> _userRoleRepository;
        private ILogger<AuthService> _loggerService;
        private readonly IPasswordHasher<User> _passwordHasher;

        private LoginResponse _loginResponse { get; set; }

        public AuthService(IConfiguration configuration,
            ILogger<AuthService> loggerService,
            IRepository<User> userRepository,
            IRepository<UserRole> userRoleRepository,             
            IPasswordHasher<User> passwordHasher)
        {
            _configuration = configuration;
            _userRepository = userRepository;
            _userRoleRepository = userRoleRepository;
            _passwordHasher = passwordHasher;
            _loggerService = loggerService;
        }

        public async Task<LoginResponse> ValidateUser(LoginModel userModel)
        {
            var userResult =   _userRepository.GetAll(x => x.UserName == userModel.userName)?.FirstOrDefault();
            if (userResult is null)
            {
                _loginResponse = new LoginResponse(new User(), false, "User not found.");
                return _loginResponse;
            }

            //Valdiate the password:
            var hasher = new PasswordHasher<User>();
            hasher.HashPassword(userResult, userResult.PasswordHash);

            // Verify password
            var result = hasher.VerifyHashedPassword(userResult, userResult.PasswordHash, userModel.password);
            bool isValid = result != PasswordVerificationResult.Failed;
            if (isValid)
            {
                _loginResponse = new LoginResponse(userResult, true, "User Logged in Successfully.");
                var userRole = _userRoleRepository.GetAll(a => a.UserId == userResult.UserId).FirstOrDefault();

                //Generate the Token
                var accessToken = this.GenerateToken(_loginResponse, userModel.userName, userRole.RoleId);
                if (!string.IsNullOrEmpty(accessToken))
                {
                    _loginResponse.AccessToken = accessToken;
                }
                else
                {
                    _loginResponse.IsLoggedInSuccess = false;
                    _loginResponse.message = $"Unbale to generate the Token for user {userModel.userName}";
                }
            }
            else
            {
                _loginResponse = new LoginResponse(userResult, false, "Please valdiate UserName and Password.");
            }
            _loginResponse.UserDetails.PasswordHash = string.Empty;
            return _loginResponse;
        }

        private string GenerateToken(LoginResponse userResponseModel, string username, int roleId)
        {
            var jwt = _configuration.GetSection("JwtToken");
            var keyBytes = Convert.FromBase64String(jwt["Key"]!);

            var securityKey = new SymmetricSecurityKey(keyBytes);
            var credentials = new SigningCredentials(securityKey, SecurityAlgorithms.HmacSha256);

            var claims = new List<Claim>
            {
                new(JwtRegisteredClaimNames.Sub, $"{userResponseModel.UserDetails.UserId}"),
                new("name", username),
                new("FullName", $"{userResponseModel.UserDetails.FullName}"),                 
                new("role", $"{roleId}"),
                new(JwtRegisteredClaimNames.Jti, Guid.NewGuid().ToString())
             };

            var expires = DateTime.UtcNow.AddMinutes(jwt.GetValue<int>("ExpiryMinutes"));

            var token = new JwtSecurityToken(issuer: jwt["Issuer"], audience: jwt["Audience"],
                claims: claims,
                expires: expires,
                signingCredentials: credentials);

            string accessToken = new JwtSecurityTokenHandler().WriteToken(token);
            return accessToken;
        }

        public async Task<bool> CreateUser(UserModel model)
        {
            _loggerService.LogInformation($"CreateUser process started to create new User {model.UserName}");

            User newUser = new User();
            newUser.IsActive = true;
            newUser.FullName = model.FullName;
            newUser.UserName = model.UserName;
            newUser.CreatedDate = DateTime.UtcNow;
            newUser.PasswordHash = _passwordHasher.HashPassword(newUser, model.password);

            var isUserCreated = await _userRepository.AddItem(newUser);
            if (isUserCreated)
            {
                //Create Role
                UserRole userRole = new UserRole();
                userRole.UserId = newUser.UserId;
                userRole.RoleId = model.roleId;

                var isUserRoleCreated = await _userRoleRepository.AddItem(userRole);
                if (!isUserRoleCreated)
                {
                    _loggerService.LogError($"CreateUser process failed while creating the UserRole {model.UserName} for Role Id {model.roleId}");
                }
            }

            return isUserCreated;
        }
    }
}
