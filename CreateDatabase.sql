-- Script tạo database và bảng cho ứng dụng UserSignupLogin
-- Chạy script này trong SQL Server Management Studio hoặc SQL Server

USE master;
GO

-- Tạo database nếu chưa tồn tại
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'DBuserSignupLogin')
BEGIN
    CREATE DATABASE DBuserSignupLogin;
    PRINT 'Database DBuserSignupLogin đã được tạo thành công!';
END
ELSE
BEGIN
    PRINT 'Database DBuserSignupLogin đã tồn tại.';
END
GO

-- Sử dụng database vừa tạo
USE DBuserSignupLogin;
GO

-- Tạo bảng TBLUserInfo nếu chưa tồn tại
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'TBLUserInfo')
BEGIN
    CREATE TABLE dbo.TBLUserInfo (
        IdUs INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        UsernameUs VARCHAR(20) NULL,
        PasswordUs VARCHAR(255) NULL
    );
    PRINT 'Bảng TBLUserInfo đã được tạo thành công!';
END
ELSE
BEGIN
    PRINT 'Bảng TBLUserInfo đã tồn tại.';
END
GO

-- Tạo bảng SanPham nếu chưa tồn tại
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'SanPham')
BEGIN
    CREATE TABLE dbo.SanPham (
        MaSP INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        TenSP NVARCHAR(200) NOT NULL,
        LoaiSP NVARCHAR(100) NULL,
        GiaBan DECIMAL(18,2) NOT NULL,
        SoLuong INT DEFAULT 0,
        MoTa NVARCHAR(MAX) NULL
    );
    PRINT 'Bảng SanPham đã được tạo thành công!';
    
    -- Thêm dữ liệu mẫu cho bảng SanPham
    INSERT INTO SanPham (TenSP, LoaiSP, GiaBan, SoLuong)
    VALUES
    (N'Bánh Quy Bơ Danisa', N'Bánh Quy', 120000, 50),
    (N'Kẹo Sôcôla M&M', N'Kẹo', 35000, 100),
    (N'Bánh Oreo Socola', N'Bánh', 28000, 80),
    (N'Kẹo Dẻo Haribo', N'Kẹo Dẻo', 45000, 60),
    (N'Bánh ChocoPie Orion', N'Bánh', 55000, 120);
    PRINT 'Đã thêm ' + CAST(@@ROWCOUNT AS VARCHAR(10)) + ' sản phẩm mẫu vào bảng SanPham.';
END
ELSE
BEGIN
    PRINT 'Bảng SanPham đã tồn tại.';
END
GO

-- Kiểm tra kết quả
SELECT 'Bảng TBLUserInfo:' AS TableName;
SELECT * FROM TBLUserInfo;
GO

SELECT 'Bảng SanPham:' AS TableName;
SELECT * FROM SanPham;
GO

