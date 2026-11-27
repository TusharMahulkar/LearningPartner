using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace SQLDataLayer.DataModel;

[Index("UserName", Name = "UQ_Users_NormalizedUserName", IsUnique = true)]
public partial class User
{
    [Key]
    public int UserId { get; set; }

    [StringLength(100)]
    public string UserName { get; set; } = null!;

    [StringLength(100)]
    public string FullName { get; set; } = null!;

    [StringLength(512)]
    public string PasswordHash { get; set; } = null!;

    public bool IsActive { get; set; }

    [Column("createdDate")]
    public DateTime CreatedDate { get; set; }
}
