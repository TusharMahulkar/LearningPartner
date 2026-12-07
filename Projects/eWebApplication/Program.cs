using eShopWebApplication.Filters;
using eShopWebApplication.Services;
using eShopWebApplication.Services.IServiceInterface;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using Microsoft.Extensions.Caching.Hybrid;

using Microsoft.OpenApi;

using Serilog;
using SQLDataLayer.DataModel;
using SQLDataLayer.Repository;

namespace eWebApplication
{
    public class Program
    {
        public static void Main(string[] args)
        {
            var builder = WebApplication.CreateBuilder(args);

            //REad the configuration Keys
            var issuer = builder.Configuration["JwtToken:Issuer"];
            var audience = builder.Configuration["Jwt:Audience"];
            var keyBytes = Convert.FromBase64String(builder.Configuration["JwtToken:Key"]!);


            builder.Services.AddMemoryCache();


            builder.Services
                .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
                .AddJwtBearer(options =>
                {
                    options.MapInboundClaims = false;

                    options.TokenValidationParameters =
                        new TokenValidationParameters
                        {
                            ValidateIssuer = false,
                            ValidateAudience = false,
                            ValidateLifetime = true,
                            ValidateIssuerSigningKey = true,

                            ValidIssuer = issuer,
                            ValidAudience = audience,

                            IssuerSigningKey = new SymmetricSecurityKey(keyBytes),
                            ValidAlgorithms = new[] { SecurityAlgorithms.HmacSha256 },

                            NameClaimType = "name",
                            RoleClaimType = "role",

                        };
                });



            //Method level or Controller level 
            builder.Services.AddControllers();

            //Register the filter 
            builder.Services.AddScoped<CustomActionFilter>();

            //////Add Global level filter
            //builder.Services.AddControllers(options =>
            //{                
            //    options.Filters.AddService<ErrorHandlingFilter>();
            //});


            /////// Configure Serilog
            builder.Host.UseSerilog((context, services, configuration) =>
            {
                configuration
                    .ReadFrom.Configuration(context.Configuration)
                    .ReadFrom.Services(services);
            });

            //builder.Services.AddTransient<ExceptionMiddleware>();
            var connectionString = builder.Configuration.GetConnectionString("DefaultConnection");
            builder.Services.AddDbContext<eShopWebDB>(options =>
                options.UseSqlServer(connectionString)
                .UseQueryTrackingBehavior(QueryTrackingBehavior.NoTracking)
            );

            builder.Services.AddScoped<IPasswordHasher<User>, PasswordHasher<User>>();
            builder.Services.AddScoped(typeof(IRepository<>), typeof(Repository<>));
            builder.Services.AddScoped<ICustomerService, CustomerService>();
            builder.Services.AddScoped<IProductService, ProductService>();
            builder.Services.AddScoped<IOrderService, OrderService>();
            builder.Services.AddScoped<IAuthInterface, AuthService>();

            builder.Services.AddEndpointsApiExplorer();

            builder.Services.AddSwaggerGen(options =>
            {
                options.SwaggerDoc("v1", new OpenApiInfo
                {
                    Title = "My Web API",
                    Version = "v1"
                });

                options.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
                {
                    Name = "Authorization",
                    Type = SecuritySchemeType.Http,
                    Scheme = "bearer",
                    BearerFormat = "JWT",
                    In = ParameterLocation.Header,
                    Description = "Enter your JWT access token."
                });

                options.AddSecurityRequirement(document =>
                new OpenApiSecurityRequirement
                {
                        {
                            new OpenApiSecuritySchemeReference("Bearer", document),
                            new List<string>()
                        }
                });
            });



            //user service
            var app = builder.Build();
            app.UseHttpsRedirection();

            app.UseSwagger();
            app.UseSwaggerUI();

            //app.UseMiddleware<ExceptionMiddleware>();

            //app.UseAuthorization();
            app.MapControllers();

            try
            {
                app.Run();
            }
            finally
            {
                Log.CloseAndFlush();
            }
        }
    }
}
