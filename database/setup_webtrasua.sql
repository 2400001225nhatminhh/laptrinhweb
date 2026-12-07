-- ============================================================
-- File: setup_webtrasua.sql
-- Mô tả: Khởi tạo toàn bộ CSDL 'webtrasua' cho ứng dụng Web Bán Trà Sữa
-- SQL Server: localhost
-- ============================================================

USE master;
GO

-- Tạo mới database nếu chưa tồn tại (nếu đã có sẽ xóa và tạo lại sạch sẽ)
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'webtrasua')
BEGIN
    ALTER DATABASE [webtrasua] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [webtrasua];
END
GO

CREATE DATABASE [webtrasua];
GO

USE [webtrasua];
GO

-- 1. Bảng Users (Người dùng / Đăng nhập)
CREATE TABLE Users (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL UNIQUE,
    Password NVARCHAR(100) NOT NULL,
    FullName NVARCHAR(100) NOT NULL
);
GO

-- 2. Bảng Products (Sản phẩm trà sữa)
CREATE TABLE Products (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(150) NOT NULL,
    Price DECIMAL(18, 0) NOT NULL CHECK (Price >= 0),
    Description NVARCHAR(MAX) NOT NULL,
    ImageUrl NVARCHAR(300) NULL
);
GO

-- 3. Bảng CartItems (Giỏ hàng của từng người dùng)
CREATE TABLE CartItems (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL,
    ProductId INT NOT NULL,
    Quantity INT NOT NULL DEFAULT 1 CHECK (Quantity > 0),
    CONSTRAINT FK_CartItems_Users FOREIGN KEY (UserId) REFERENCES Users(Id) ON DELETE CASCADE,
    CONSTRAINT FK_CartItems_Products FOREIGN KEY (ProductId) REFERENCES Products(Id) ON DELETE CASCADE,
    CONSTRAINT UQ_CartItems_User_Product UNIQUE (UserId, ProductId)
);
GO

-- 4. Bảng Orders (Hóa đơn thanh toán)
CREATE TABLE Orders (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL,
    OrderDate DATETIME NOT NULL DEFAULT GETDATE(),
    TotalAmount DECIMAL(18, 0) NOT NULL CHECK (TotalAmount >= 0),
    CONSTRAINT FK_Orders_Users FOREIGN KEY (UserId) REFERENCES Users(Id)
);
GO

-- 5. Bảng OrderDetails (Chi tiết hóa đơn)
CREATE TABLE OrderDetails (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    ProductName NVARCHAR(150) NOT NULL,
    UnitPrice DECIMAL(18, 0) NOT NULL CHECK (UnitPrice >= 0),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    CONSTRAINT FK_OrderDetails_Orders FOREIGN KEY (OrderId) REFERENCES Orders(Id) ON DELETE CASCADE,
    CONSTRAINT FK_OrderDetails_Products FOREIGN KEY (ProductId) REFERENCES Products(Id)
);
GO

-- ============================================================
-- DỮ LIỆU MẪU
-- ============================================================

-- Tài khoản đăng nhập mẫu
INSERT INTO Users (Username, Password, FullName) VALUES
(N'admin', N'123456', N'Quản Trị Viên'),
(N'khachhang', N'123456', N'Nguyễn Văn A');
GO

-- Danh sách sản phẩm trà sữa mẫu
INSERT INTO Products (Name, Price, Description, ImageUrl) VALUES
(
    N'Trà Sữa Trân Châu Đường Đen',
    35000,
    N'Sự kết hợp hoàn hảo giữa hồng trà ủ lạnh đậm vị, sữa tươi thanh béo và trân châu đường đen nấu chậm dẻo mềm thơm lừng. Vị ngọt vừa phải, thích hợp dùng kèm đá mát lạnh.',
    N'/images/trasua-duongden.svg'
),
(
    N'Trà Sữa Matcha Kem Cheese',
    42000,
    N'Bột trà xanh Matcha Nhật Bản nguyên chất hòa quyện cùng sữa tươi mềm mịn, phủ lớp kem phô mai mặn béo thơm ngậy phía trên tạo nên hậu vị thanh mát khó quên.',
    N'/images/trasua-matcha.svg'
),
(
    N'Trà Sữa Ô Long Rang',
    38000,
    N'Trà Ô Long tuyển chọn được rang thơm dịu nhẹ, pha cùng sữa béo chuẩn vị Đài Loan. Hương trà đậm đà, ít ngọt, mang lại cảm giác thư giãn dễ chịu.',
    N'/images/trasua-olong.svg'
),
(
    N'Trà Sữa Khoai Môn Nghiền',
    40000,
    N'Khoai môn tươi hấp chín nghiền mịn kết hợp cùng trà sữa thơm béo, tạo nên màu tím tự nhiên bắt mắt và độ bùi béo đặc trưng trong từng ngụm trà.',
    N'/images/trasua-khoaimon.svg'
),
(
    N'Trà Sữa Socola Trân Châu',
    39000,
    N'Socola nguyên chất đậm đà hòa quyện với lớp sữa mịn màng cùng trân châu dai giòn. Lựa chọn lý tưởng cho tín đồ yêu thích vị ngọt béo nồng nàn.',
    N'/images/trasua-socola.svg'
),
(
    N'Trà Sữa Dâu Tây Kem Sữa',
    45000,
    N'Mứt dâu tây tươi chua ngọt tự nhiên kết hợp với trà sữa thanh mát và lớp milkfoam mịn nhẹ. Hương vị tươi mới, ngọt dịu và cực kỳ bắt vị.',
    N'/images/trasua-dautay.svg'
);
GO

-- Kiểm tra dữ liệu sau khi khởi tạo
SELECT * FROM Users;
SELECT * FROM Products;
GO
