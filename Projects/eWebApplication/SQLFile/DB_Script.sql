USE [master]
GO
/****** Object:  Database [eShopWebDB]    Script Date: 12/7/2026 4:57:37 PM ******/
CREATE DATABASE [eShopWebDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'eShopWebDB', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\eShopWebDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'eShopWebDB_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\eShopWebDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT
GO
ALTER DATABASE [eShopWebDB] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [eShopWebDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [eShopWebDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [eShopWebDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [eShopWebDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [eShopWebDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [eShopWebDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [eShopWebDB] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [eShopWebDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [eShopWebDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [eShopWebDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [eShopWebDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [eShopWebDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [eShopWebDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [eShopWebDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [eShopWebDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [eShopWebDB] SET  ENABLE_BROKER 
GO
ALTER DATABASE [eShopWebDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [eShopWebDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [eShopWebDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [eShopWebDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [eShopWebDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [eShopWebDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [eShopWebDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [eShopWebDB] SET RECOVERY FULL 
GO
ALTER DATABASE [eShopWebDB] SET  MULTI_USER 
GO
ALTER DATABASE [eShopWebDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [eShopWebDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [eShopWebDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [eShopWebDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [eShopWebDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [eShopWebDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
EXEC sys.sp_db_vardecimal_storage_format N'eShopWebDB', N'ON'
GO
ALTER DATABASE [eShopWebDB] SET QUERY_STORE = OFF
GO
USE [eShopWebDB]
GO
/****** Object:  User [ICERTIS\ILPT6543$]    Script Date: 12/7/2026 4:57:37 PM ******/
CREATE USER [ICERTIS\ILPT6543$] FOR LOGIN [ICERTIS\ILPT6543$] WITH DEFAULT_SCHEMA=[dbo]
GO
ALTER ROLE [db_datareader] ADD MEMBER [ICERTIS\ILPT6543$]
GO
ALTER ROLE [db_datawriter] ADD MEMBER [ICERTIS\ILPT6543$]
GO
/****** Object:  Table [dbo].[Addresses]    Script Date: 12/7/2026 4:57:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Addresses](
	[AddressId] [int] IDENTITY(1,1) NOT NULL,
	[CustomerId] [int] NOT NULL,
	[AddressLine] [nvarchar](200) NOT NULL,
	[City] [nvarchar](100) NOT NULL,
	[State] [nvarchar](100) NOT NULL,
	[PostalCode] [nvarchar](12) NOT NULL,
	[Country] [nvarchar](100) NOT NULL,
	[IsDefault] [bit] NOT NULL,
 CONSTRAINT [PK_Addresses] PRIMARY KEY CLUSTERED 
(
	[AddressId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Categories]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Categories](
	[CategoryId] [int] IDENTITY(1,1) NOT NULL,
	[CategoryName] [nvarchar](100) NOT NULL,
	[Description] [nvarchar](500) NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedDate] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_Categories] PRIMARY KEY CLUSTERED 
(
	[CategoryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Customers]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customers](
	[CustomerId] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[LastName] [nvarchar](50) NOT NULL,
	[Email] [nvarchar](150) NOT NULL,
	[Phone] [nvarchar](20) NULL,
	[CreatedDate] [datetime2](7) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedBy] [int] NULL,
 CONSTRAINT [PK_Customers] PRIMARY KEY CLUSTERED 
(
	[CustomerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderItems]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderItems](
	[OrderItemId] [int] IDENTITY(1,1) NOT NULL,
	[OrderId] [int] NOT NULL,
	[ProductId] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
	[UnitPrice] [decimal](12, 2) NOT NULL,
 CONSTRAINT [PK_OrderItems] PRIMARY KEY CLUSTERED 
(
	[OrderItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[OrderId] [int] IDENTITY(1,1) NOT NULL,
	[CustomerId] [int] NOT NULL,
	[AddressId] [int] NOT NULL,
	[OrderDate] [datetime2](7) NOT NULL,
	[OrderStatus] [nvarchar](20) NOT NULL,
	[TotalAmount] [decimal](12, 2) NOT NULL,
	[Notes] [nvarchar](500) NULL,
 CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED 
(
	[OrderId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Payments]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Payments](
	[PaymentId] [int] IDENTITY(1,1) NOT NULL,
	[OrderId] [int] NOT NULL,
	[PaymentDate] [datetime2](7) NOT NULL,
	[Amount] [decimal](12, 2) NOT NULL,
	[PaymentMethod] [nvarchar](30) NOT NULL,
	[PaymentStatus] [nvarchar](20) NOT NULL,
	[TransactionReference] [nvarchar](100) NULL,
 CONSTRAINT [PK_Payments] PRIMARY KEY CLUSTERED 
(
	[PaymentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Permissions]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Permissions](
	[PermissionId] [int] IDENTITY(1,1) NOT NULL,
	[PermissionName] [nvarchar](150) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[PermissionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Products]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[ProductId] [int] IDENTITY(1,1) NOT NULL,
	[CategoryId] [int] NOT NULL,
	[ProductName] [nvarchar](150) NOT NULL,
	[Description] [nvarchar](1000) NULL,
	[SKU] [nvarchar](50) NOT NULL,
	[Price] [decimal](12, 2) NOT NULL,
	[StockQuantity] [int] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedDate] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_Products] PRIMARY KEY CLUSTERED 
(
	[ProductId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Reviews]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Reviews](
	[ReviewId] [int] IDENTITY(1,1) NOT NULL,
	[CustomerId] [int] NOT NULL,
	[ProductId] [int] NOT NULL,
	[Rating] [int] NOT NULL,
	[Comment] [nvarchar](1000) NULL,
	[ReviewDate] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_Reviews] PRIMARY KEY CLUSTERED 
(
	[ReviewId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Roles]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Roles](
	[RoleId] [int] IDENTITY(1,1) NOT NULL,
	[RoleName] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[RoleId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserRoles]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserRoles](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[RoleId] [int] NOT NULL,
 CONSTRAINT [PK_UserRoles] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 12/7/2026 4:57:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserId] [int] IDENTITY(1,1) NOT NULL,
	[UserName] [nvarchar](100) NOT NULL,
	[FullName] [nvarchar](100) NOT NULL,
	[PasswordHash] [nvarchar](512) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[createdDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Addresses] ON 
GO
INSERT [dbo].[Addresses] ([AddressId], [CustomerId], [AddressLine], [City], [State], [PostalCode], [Country], [IsDefault]) VALUES (1, 1, N'12 MG Road', N'Pune', N'Maharashtra', N'411001', N'India', 1)
GO
INSERT [dbo].[Addresses] ([AddressId], [CustomerId], [AddressLine], [City], [State], [PostalCode], [Country], [IsDefault]) VALUES (2, 1, N'Flat 4, Green Park', N'Pune', N'Maharashtra', N'411045', N'India', 0)
GO
INSERT [dbo].[Addresses] ([AddressId], [CustomerId], [AddressLine], [City], [State], [PostalCode], [Country], [IsDefault]) VALUES (3, 2, N'25 FC Road', N'Pune', N'Maharashtra', N'411004', N'India', 1)
GO
INSERT [dbo].[Addresses] ([AddressId], [CustomerId], [AddressLine], [City], [State], [PostalCode], [Country], [IsDefault]) VALUES (4, 3, N'18 Dharampeth', N'Nagpur', N'Maharashtra', N'440010', N'India', 1)
GO
INSERT [dbo].[Addresses] ([AddressId], [CustomerId], [AddressLine], [City], [State], [PostalCode], [Country], [IsDefault]) VALUES (5, 4, N'7 College Road', N'Nashik', N'Maharashtra', N'422005', N'India', 1)
GO
INSERT [dbo].[Addresses] ([AddressId], [CustomerId], [AddressLine], [City], [State], [PostalCode], [Country], [IsDefault]) VALUES (6, 5, N'44 Civil Lines', N'Nagpur', N'Maharashtra', N'440001', N'India', 1)
GO
SET IDENTITY_INSERT [dbo].[Addresses] OFF
GO
SET IDENTITY_INSERT [dbo].[Categories] ON 
GO
INSERT [dbo].[Categories] ([CategoryId], [CategoryName], [Description], [IsActive], [CreatedDate]) VALUES (1, N'Electronics', N'Computers, phones, and electronic devices', 1, CAST(N'2026-10-12T22:06:10.3192733' AS DateTime2))
GO
INSERT [dbo].[Categories] ([CategoryId], [CategoryName], [Description], [IsActive], [CreatedDate]) VALUES (2, N'Accessories', N'Computer and mobile accessories', 1, CAST(N'2026-10-12T22:06:10.3192733' AS DateTime2))
GO
INSERT [dbo].[Categories] ([CategoryId], [CategoryName], [Description], [IsActive], [CreatedDate]) VALUES (3, N'Clothing', N'Clothing and fashion', 1, CAST(N'2026-10-12T22:06:10.3192733' AS DateTime2))
GO
INSERT [dbo].[Categories] ([CategoryId], [CategoryName], [Description], [IsActive], [CreatedDate]) VALUES (4, N'Home & Kitchen', N'Products for home and kitchen', 1, CAST(N'2026-10-12T22:06:10.3192733' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO
SET IDENTITY_INSERT [dbo].[Customers] ON 
GO
INSERT [dbo].[Customers] ([CustomerId], [FirstName], [LastName], [Email], [Phone], [CreatedDate], [IsActive], [CreatedBy]) VALUES (1, N'Rahul', N'Sharma', N'rahul.sharma@example.com', N'9876543210', CAST(N'2026-10-12T22:06:10.3192733' AS DateTime2), 1, NULL)
GO
INSERT [dbo].[Customers] ([CustomerId], [FirstName], [LastName], [Email], [Phone], [CreatedDate], [IsActive], [CreatedBy]) VALUES (2, N'Priya', N'Patil', N'priya.patil@example.com', N'9876543211', CAST(N'2026-10-12T22:06:10.3192733' AS DateTime2), 1, NULL)
GO
INSERT [dbo].[Customers] ([CustomerId], [FirstName], [LastName], [Email], [Phone], [CreatedDate], [IsActive], [CreatedBy]) VALUES (3, N'Amit', N'Joshi', N'amit.joshi@example.com', N'9876543212', CAST(N'2026-10-12T22:06:10.3192733' AS DateTime2), 1, NULL)
GO
INSERT [dbo].[Customers] ([CustomerId], [FirstName], [LastName], [Email], [Phone], [CreatedDate], [IsActive], [CreatedBy]) VALUES (4, N'Neha', N'Deshmukh', N'neha.deshmukh@example.com', N'9876543213', CAST(N'2026-10-12T22:06:10.3192733' AS DateTime2), 1, NULL)
GO
INSERT [dbo].[Customers] ([CustomerId], [FirstName], [LastName], [Email], [Phone], [CreatedDate], [IsActive], [CreatedBy]) VALUES (5, N'Vikram', N'Kulkarni', N'vikram.kulkarni@example.com', N'9876543214', CAST(N'2026-10-12T22:06:10.3192733' AS DateTime2), 1, NULL)
GO
INSERT [dbo].[Customers] ([CustomerId], [FirstName], [LastName], [Email], [Phone], [CreatedDate], [IsActive], [CreatedBy]) VALUES (6, N'TEST', N'TEST', N'test@test.com', N'98745623', CAST(N'2026-10-15T15:44:51.5080000' AS DateTime2), 1, 0)
GO
INSERT [dbo].[Customers] ([CustomerId], [FirstName], [LastName], [Email], [Phone], [CreatedDate], [IsActive], [CreatedBy]) VALUES (7, N'Tushar', N'Mahulkar', N'tushar.test@test.com', N'987456321', CAST(N'2026-10-17T08:25:12.7713145' AS DateTime2), 1, NULL)
GO
INSERT [dbo].[Customers] ([CustomerId], [FirstName], [LastName], [Email], [Phone], [CreatedDate], [IsActive], [CreatedBy]) VALUES (9, N'TET', N'TEST', N'TEST-1@test.com', N'1234567896', CAST(N'2026-10-18T21:35:37.4996957' AS DateTime2), 1, NULL)
GO
SET IDENTITY_INSERT [dbo].[Customers] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderItems] ON 
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (1, 1, 1, 1, CAST(55000.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (2, 1, 4, 2, CAST(800.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (3, 2, 2, 1, CAST(25000.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (4, 3, 4, 2, CAST(800.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (5, 4, 3, 1, CAST(9500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (6, 4, 5, 1, CAST(1200.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (7, 4, 7, 1, CAST(99.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (8, 5, 7, 1, CAST(599.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (9, 6, 8, 1, CAST(2499.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (10, 6, 9, 1, CAST(1499.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (11, 10, 1, 10, CAST(500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (12, 10, 2, 5, CAST(1500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (17, 11, 1, 10, CAST(500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (18, 11, 2, 5, CAST(1500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (20, 12, 1, 5, CAST(100.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (21, 12, 2, 10, CAST(50.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (22, 12, 3, 10, CAST(25.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (23, 13, 1, 5, CAST(100.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (24, 13, 2, 10, CAST(50.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (25, 13, 3, 10, CAST(25.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (26, 14, 1, 10, CAST(500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (27, 14, 2, 5, CAST(1500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (28, 14, 3, 10, CAST(1200.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (29, 14, 4, 15, CAST(1500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (30, 15, 1, 10, CAST(500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (31, 15, 2, 5, CAST(1500.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (32, 15, 3, 10, CAST(1200.00 AS Decimal(12, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [UnitPrice]) VALUES (33, 15, 4, 10, CAST(1500.00 AS Decimal(12, 2)))
GO
SET IDENTITY_INSERT [dbo].[OrderItems] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (1, 1, 1, CAST(N'2026-10-12T22:06:10.3669821' AS DateTime2), N'Confirmed', CAST(56600.00 AS Decimal(12, 2)), N'Please call before delivery')
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (2, 2, 3, CAST(N'2026-10-12T22:06:10.3669821' AS DateTime2), N'Pending', CAST(25000.00 AS Decimal(12, 2)), NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (3, 1, 2, CAST(N'2026-10-12T22:06:10.3669821' AS DateTime2), N'Delivered', CAST(1600.00 AS Decimal(12, 2)), NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (4, 3, 4, CAST(N'2026-10-12T22:06:10.3669821' AS DateTime2), N'Shipped', CAST(10799.00 AS Decimal(12, 2)), N'Deliver during business hours')
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (5, 4, 5, CAST(N'2026-10-12T22:06:10.3669821' AS DateTime2), N'Cancelled', CAST(599.00 AS Decimal(12, 2)), N'Cancelled by customer')
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (6, 5, 6, CAST(N'2026-10-12T22:06:10.3669821' AS DateTime2), N'Delivered', CAST(3998.00 AS Decimal(12, 2)), NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (9, 1, 1, CAST(N'2026-10-24T13:48:12.4540000' AS DateTime2), N'Pending', CAST(0.00 AS Decimal(12, 2)), NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (10, 1, 1, CAST(N'2026-10-24T13:48:12.4540000' AS DateTime2), N'Pending', CAST(0.00 AS Decimal(12, 2)), NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (11, 1, 1, CAST(N'2026-10-24T13:48:12.4540000' AS DateTime2), N'Pending', CAST(0.00 AS Decimal(12, 2)), NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (12, 2, 1, CAST(N'2026-10-24T15:29:53.1980000' AS DateTime2), N'Pending', CAST(0.00 AS Decimal(12, 2)), NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (13, 2, 1, CAST(N'2026-10-24T15:29:53.1980000' AS DateTime2), N'Pending', CAST(0.00 AS Decimal(12, 2)), NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (14, 1, 1, CAST(N'2026-10-24T13:48:12.4540000' AS DateTime2), N'Pending', CAST(0.00 AS Decimal(12, 2)), NULL)
GO
INSERT [dbo].[Orders] ([OrderId], [CustomerId], [AddressId], [OrderDate], [OrderStatus], [TotalAmount], [Notes]) VALUES (15, 1, 1, CAST(N'2026-10-24T13:48:12.4540000' AS DateTime2), N'Pending', CAST(0.00 AS Decimal(12, 2)), NULL)
GO
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[Payments] ON 
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentDate], [Amount], [PaymentMethod], [PaymentStatus], [TransactionReference]) VALUES (1, 1, CAST(N'2026-10-12T22:06:10.3827380' AS DateTime2), CAST(56600.00 AS Decimal(12, 2)), N'UPI', N'Success', N'TXN-1001')
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentDate], [Amount], [PaymentMethod], [PaymentStatus], [TransactionReference]) VALUES (2, 2, CAST(N'2026-10-12T22:06:10.3827380' AS DateTime2), CAST(25000.00 AS Decimal(12, 2)), N'Card', N'Pending', N'TXN-1002')
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentDate], [Amount], [PaymentMethod], [PaymentStatus], [TransactionReference]) VALUES (3, 3, CAST(N'2026-10-12T22:06:10.3827380' AS DateTime2), CAST(1600.00 AS Decimal(12, 2)), N'UPI', N'Success', N'TXN-1003')
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentDate], [Amount], [PaymentMethod], [PaymentStatus], [TransactionReference]) VALUES (4, 4, CAST(N'2026-10-12T22:06:10.3827380' AS DateTime2), CAST(10799.00 AS Decimal(12, 2)), N'NetBanking', N'Success', N'TXN-1004')
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentDate], [Amount], [PaymentMethod], [PaymentStatus], [TransactionReference]) VALUES (5, 5, CAST(N'2026-10-12T22:06:10.3827380' AS DateTime2), CAST(599.00 AS Decimal(12, 2)), N'Card', N'Refunded', N'TXN-1005')
GO
INSERT [dbo].[Payments] ([PaymentId], [OrderId], [PaymentDate], [Amount], [PaymentMethod], [PaymentStatus], [TransactionReference]) VALUES (6, 6, CAST(N'2026-10-12T22:06:10.3827380' AS DateTime2), CAST(3998.00 AS Decimal(12, 2)), N'CashOnDelivery', N'Pending', N'TXN-1006')
GO
SET IDENTITY_INSERT [dbo].[Payments] OFF
GO
SET IDENTITY_INSERT [dbo].[Permissions] ON 
GO
INSERT [dbo].[Permissions] ([PermissionId], [PermissionName]) VALUES (2, N'Employee.Create')
GO
INSERT [dbo].[Permissions] ([PermissionId], [PermissionName]) VALUES (4, N'Employee.Delete')
GO
INSERT [dbo].[Permissions] ([PermissionId], [PermissionName]) VALUES (3, N'Employee.Update')
GO
INSERT [dbo].[Permissions] ([PermissionId], [PermissionName]) VALUES (1, N'Employee.View')
GO
SET IDENTITY_INSERT [dbo].[Permissions] OFF
GO
SET IDENTITY_INSERT [dbo].[Products] ON 
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (1, 1, N'Business Laptop', N'14-inch laptop for everyday work', N'EL-LAP-001', CAST(55000.00 AS Decimal(12, 2)), 10, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (2, 1, N'Android Smartphone', N'128 GB smartphone', N'EL-MOB-001', CAST(25000.00 AS Decimal(12, 2)), 25, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (3, 1, N'LED Monitor', N'24-inch Full HD monitor', N'EL-MON-001', CAST(9500.00 AS Decimal(12, 2)), 12, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (4, 2, N'Wireless Mouse', N'Wireless optical mouse', N'AC-MOU-001', CAST(800.00 AS Decimal(12, 2)), 50, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (5, 2, N'USB Keyboard', N'Full-size USB keyboard', N'AC-KEY-001', CAST(1200.00 AS Decimal(12, 2)), 35, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (6, 2, N'USB-C Hub', N'6-in-1 USB-C hub', N'AC-HUB-001', CAST(2200.00 AS Decimal(12, 2)), 20, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (7, 3, N'Cotton T-Shirt', N'Everyday cotton T-shirt', N'CL-TSH-001', CAST(599.00 AS Decimal(12, 2)), 100, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (8, 3, N'Running Shoes', N'Lightweight running shoes', N'CL-SHO-001', CAST(2499.00 AS Decimal(12, 2)), 30, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (9, 4, N'Electric Kettle', N'1.5-litre electric kettle', N'HK-KET-001', CAST(1499.00 AS Decimal(12, 2)), 18, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
INSERT [dbo].[Products] ([ProductId], [CategoryId], [ProductName], [Description], [SKU], [Price], [StockQuantity], [IsActive], [CreatedDate]) VALUES (10, 4, N'Mixer Grinder', N'Kitchen mixer grinder', N'HK-MIX-001', CAST(3299.00 AS Decimal(12, 2)), 8, 1, CAST(N'2026-10-12T22:06:10.3508934' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[Products] OFF
GO
SET IDENTITY_INSERT [dbo].[Reviews] ON 
GO
INSERT [dbo].[Reviews] ([ReviewId], [CustomerId], [ProductId], [Rating], [Comment], [ReviewDate]) VALUES (1, 1, 1, 5, N'Good laptop for office work', CAST(N'2026-10-12T22:06:10.3990624' AS DateTime2))
GO
INSERT [dbo].[Reviews] ([ReviewId], [CustomerId], [ProductId], [Rating], [Comment], [ReviewDate]) VALUES (2, 2, 2, 4, N'Good value for money', CAST(N'2026-10-12T22:06:10.3990624' AS DateTime2))
GO
INSERT [dbo].[Reviews] ([ReviewId], [CustomerId], [ProductId], [Rating], [Comment], [ReviewDate]) VALUES (3, 3, 4, 5, N'Works well and is easy to use', CAST(N'2026-10-12T22:06:10.3990624' AS DateTime2))
GO
INSERT [dbo].[Reviews] ([ReviewId], [CustomerId], [ProductId], [Rating], [Comment], [ReviewDate]) VALUES (4, 4, 7, 4, N'Comfortable fabric', CAST(N'2026-10-12T22:06:10.3990624' AS DateTime2))
GO
INSERT [dbo].[Reviews] ([ReviewId], [CustomerId], [ProductId], [Rating], [Comment], [ReviewDate]) VALUES (5, 5, 8, 5, N'Comfortable for daily running', CAST(N'2026-10-12T22:06:10.3990624' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[Reviews] OFF
GO
SET IDENTITY_INSERT [dbo].[Roles] ON 
GO
INSERT [dbo].[Roles] ([RoleId], [RoleName]) VALUES (1, N'Admin')
GO
INSERT [dbo].[Roles] ([RoleId], [RoleName]) VALUES (4, N'Customer')
GO
INSERT [dbo].[Roles] ([RoleId], [RoleName]) VALUES (2, N'Employee')
GO
SET IDENTITY_INSERT [dbo].[Roles] OFF
GO
SET IDENTITY_INSERT [dbo].[UserRoles] ON 
GO
INSERT [dbo].[UserRoles] ([Id], [UserId], [RoleId]) VALUES (1, 1, 1)
GO
INSERT [dbo].[UserRoles] ([Id], [UserId], [RoleId]) VALUES (2, 2, 4)
GO
INSERT [dbo].[UserRoles] ([Id], [UserId], [RoleId]) VALUES (3, 3, 2)
GO
SET IDENTITY_INSERT [dbo].[UserRoles] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 
GO
INSERT [dbo].[Users] ([UserId], [UserName], [FullName], [PasswordHash], [IsActive], [createdDate]) VALUES (1, N'tusharmahulkar', N'Tushar Mahulkar', N'AQAAAAIAAYagAAAAEDM9Q9GEnHHdl2vn9yjScfpEx4THQnechvXrbDxPUMwDtvb0kKj2MxKPbiz6fMmvsQ==', 1, CAST(N'2026-11-27T13:35:46.5722940' AS DateTime2))
GO
INSERT [dbo].[Users] ([UserId], [UserName], [FullName], [PasswordHash], [IsActive], [createdDate]) VALUES (2, N'AkashSharma', N'Akash R. Sharma', N'AQAAAAIAAYagAAAAEE6zbkdLIXMnNWZCp6uBQa/tMafprIN39p8RoE7B1McIsZx6lAzynvsNIbzVKIuiQw==', 1, CAST(N'2026-11-27T15:31:42.2823628' AS DateTime2))
GO
INSERT [dbo].[Users] ([UserId], [UserName], [FullName], [PasswordHash], [IsActive], [createdDate]) VALUES (3, N'VivekVarma', N'Vivek Varma', N'AQAAAAIAAYagAAAAEDX/0k5UyByglSkKlyztX1hIA6b9YxooNoz6iL8NCjx/nBNdxJs3HbUzKMhysJLvpA==', 1, CAST(N'2026-11-27T15:32:46.2916227' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
/****** Object:  Index [IX_Addresses_CustomerId]    Script Date: 12/7/2026 4:57:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_Addresses_CustomerId] ON [dbo].[Addresses]
(
	[CustomerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Categories_CategoryName]    Script Date: 12/7/2026 4:57:38 PM ******/
ALTER TABLE [dbo].[Categories] ADD  CONSTRAINT [UQ_Categories_CategoryName] UNIQUE NONCLUSTERED 
(
	[CategoryName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Customers_Email]    Script Date: 12/7/2026 4:57:38 PM ******/
ALTER TABLE [dbo].[Customers] ADD  CONSTRAINT [UQ_Customers_Email] UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ_OrderItems_Order_Product]    Script Date: 12/7/2026 4:57:38 PM ******/
ALTER TABLE [dbo].[OrderItems] ADD  CONSTRAINT [UQ_OrderItems_Order_Product] UNIQUE NONCLUSTERED 
(
	[OrderId] ASC,
	[ProductId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_OrderItems_ProductId]    Script Date: 12/7/2026 4:57:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_OrderItems_ProductId] ON [dbo].[OrderItems]
(
	[ProductId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Orders_CustomerId_OrderDate]    Script Date: 12/7/2026 4:57:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_Orders_CustomerId_OrderDate] ON [dbo].[Orders]
(
	[CustomerId] ASC,
	[OrderDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Payments_OrderId]    Script Date: 12/7/2026 4:57:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_Payments_OrderId] ON [dbo].[Payments]
(
	[OrderId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Permissions_PermissionName]    Script Date: 12/7/2026 4:57:38 PM ******/
ALTER TABLE [dbo].[Permissions] ADD  CONSTRAINT [UQ_Permissions_PermissionName] UNIQUE NONCLUSTERED 
(
	[PermissionName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Products_SKU]    Script Date: 12/7/2026 4:57:38 PM ******/
ALTER TABLE [dbo].[Products] ADD  CONSTRAINT [UQ_Products_SKU] UNIQUE NONCLUSTERED 
(
	[SKU] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Products_CategoryId]    Script Date: 12/7/2026 4:57:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_Products_CategoryId] ON [dbo].[Products]
(
	[CategoryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ_Reviews_Customer_Product]    Script Date: 12/7/2026 4:57:38 PM ******/
ALTER TABLE [dbo].[Reviews] ADD  CONSTRAINT [UQ_Reviews_Customer_Product] UNIQUE NONCLUSTERED 
(
	[CustomerId] ASC,
	[ProductId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Reviews_ProductId]    Script Date: 12/7/2026 4:57:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_Reviews_ProductId] ON [dbo].[Reviews]
(
	[ProductId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Roles_RoleName]    Script Date: 12/7/2026 4:57:38 PM ******/
ALTER TABLE [dbo].[Roles] ADD  CONSTRAINT [UQ_Roles_RoleName] UNIQUE NONCLUSTERED 
(
	[RoleName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Users_NormalizedUserName]    Script Date: 12/7/2026 4:57:38 PM ******/
ALTER TABLE [dbo].[Users] ADD  CONSTRAINT [UQ_Users_NormalizedUserName] UNIQUE NONCLUSTERED 
(
	[UserName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Addresses] ADD  CONSTRAINT [DF_Addresses_Country]  DEFAULT (N'India') FOR [Country]
GO
ALTER TABLE [dbo].[Addresses] ADD  CONSTRAINT [DF_Addresses_IsDefault]  DEFAULT ((0)) FOR [IsDefault]
GO
ALTER TABLE [dbo].[Categories] ADD  CONSTRAINT [DF_Categories_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Categories] ADD  CONSTRAINT [DF_Categories_CreatedDate]  DEFAULT (sysdatetime()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Customers] ADD  CONSTRAINT [DF_Customers_CreatedDate]  DEFAULT (sysdatetime()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Customers] ADD  CONSTRAINT [DF_Customers_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Orders] ADD  CONSTRAINT [DF_Orders_OrderDate]  DEFAULT (sysdatetime()) FOR [OrderDate]
GO
ALTER TABLE [dbo].[Orders] ADD  CONSTRAINT [DF_Orders_OrderStatus]  DEFAULT (N'Pending') FOR [OrderStatus]
GO
ALTER TABLE [dbo].[Orders] ADD  CONSTRAINT [DF_Orders_TotalAmount]  DEFAULT ((0)) FOR [TotalAmount]
GO
ALTER TABLE [dbo].[Payments] ADD  CONSTRAINT [DF_Payments_PaymentDate]  DEFAULT (sysdatetime()) FOR [PaymentDate]
GO
ALTER TABLE [dbo].[Payments] ADD  CONSTRAINT [DF_Payments_PaymentStatus]  DEFAULT (N'Pending') FOR [PaymentStatus]
GO
ALTER TABLE [dbo].[Products] ADD  CONSTRAINT [DF_Products_StockQuantity]  DEFAULT ((0)) FOR [StockQuantity]
GO
ALTER TABLE [dbo].[Products] ADD  CONSTRAINT [DF_Products_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Products] ADD  CONSTRAINT [DF_Products_CreatedDate]  DEFAULT (sysdatetime()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Reviews] ADD  CONSTRAINT [DF_Reviews_ReviewDate]  DEFAULT (sysdatetime()) FOR [ReviewDate]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (sysutcdatetime()) FOR [createdDate]
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [FK_OrderItems_Products] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Products] ([ProductId])
GO
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [FK_OrderItems_Products]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Categories] FOREIGN KEY([CategoryId])
REFERENCES [dbo].[Categories] ([CategoryId])
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Categories]
GO
ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD  CONSTRAINT [FK_Reviews_Products] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Products] ([ProductId])
GO
ALTER TABLE [dbo].[Reviews] CHECK CONSTRAINT [FK_Reviews_Products]
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [CK_OrderItems_Quantity] CHECK  (([Quantity]>(0)))
GO
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [CK_OrderItems_Quantity]
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [CK_OrderItems_UnitPrice] CHECK  (([UnitPrice]>=(0)))
GO
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [CK_OrderItems_UnitPrice]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [CK_Orders_OrderStatus] CHECK  (([OrderStatus]=N'Cancelled' OR [OrderStatus]=N'Delivered' OR [OrderStatus]=N'Shipped' OR [OrderStatus]=N'Confirmed' OR [OrderStatus]=N'Pending'))
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [CK_Orders_OrderStatus]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [CK_Orders_TotalAmount] CHECK  (([TotalAmount]>=(0)))
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [CK_Orders_TotalAmount]
GO
ALTER TABLE [dbo].[Payments]  WITH CHECK ADD  CONSTRAINT [CK_Payments_Amount] CHECK  (([Amount]>(0)))
GO
ALTER TABLE [dbo].[Payments] CHECK CONSTRAINT [CK_Payments_Amount]
GO
ALTER TABLE [dbo].[Payments]  WITH CHECK ADD  CONSTRAINT [CK_Payments_Method] CHECK  (([PaymentMethod]=N'Wallet' OR [PaymentMethod]=N'CashOnDelivery' OR [PaymentMethod]=N'NetBanking' OR [PaymentMethod]=N'Card' OR [PaymentMethod]=N'UPI'))
GO
ALTER TABLE [dbo].[Payments] CHECK CONSTRAINT [CK_Payments_Method]
GO
ALTER TABLE [dbo].[Payments]  WITH CHECK ADD  CONSTRAINT [CK_Payments_Status] CHECK  (([PaymentStatus]=N'Refunded' OR [PaymentStatus]=N'Failed' OR [PaymentStatus]=N'Success' OR [PaymentStatus]=N'Pending'))
GO
ALTER TABLE [dbo].[Payments] CHECK CONSTRAINT [CK_Payments_Status]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [CK_Products_Price] CHECK  (([Price]>=(0)))
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [CK_Products_Price]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [CK_Products_StockQuantity] CHECK  (([StockQuantity]>=(0)))
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [CK_Products_StockQuantity]
GO
ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD  CONSTRAINT [CK_Reviews_Rating] CHECK  (([Rating]>=(1) AND [Rating]<=(5)))
GO
ALTER TABLE [dbo].[Reviews] CHECK CONSTRAINT [CK_Reviews_Rating]
GO
USE [master]
GO
ALTER DATABASE [eShopWebDB] SET  READ_WRITE 
GO
