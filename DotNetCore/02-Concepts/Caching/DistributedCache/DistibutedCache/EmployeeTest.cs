

using System.Diagnostics.Contracts;
using System.Runtime.CompilerServices;

namespace Learning
{
    public class EmployeeTest
    {

        //Employee Dummy Data
        List<Employee> users = new List<Employee>() 
        {
            new Employee() { UserId =1, userName ="Amit" },            
            new Employee() { UserId =2, userName ="Akash" },
            new Employee() { UserId =3, userName ="Amrish" },
            new Employee() { UserId =4, userName ="Aman" },
        };



        public bool isUserExists(int userId , out string name)
        {
            bool isUSerExists = false;
            name = "";
            
            var user = users.FirstOrDefault(a => a.UserId == userId);
            if(user is not null)
            {
                name = user.userName;
                isUSerExists = true;
            }
            
            return isUSerExists;
        }


    }



    public class Employee
    {        
        public string userName { get; set; }

        public int UserId { get; set; }

        public int? age { get; set; }

        protected string aadharCard { get; set; }

        private string panCard { set; }

    
    }

    public class test : Employee
    {
        
        
    }





}
