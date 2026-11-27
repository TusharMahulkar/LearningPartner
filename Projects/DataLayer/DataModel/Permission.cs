using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace SQLDataLayer.DataModel;

[Index("PermissionName", Name = "UQ_Permissions_PermissionName", IsUnique = true)]
public partial class Permission
{
    [Key]
    public int PermissionId { get; set; }

    [StringLength(150)]
    public string PermissionName { get; set; } = null!;
}
