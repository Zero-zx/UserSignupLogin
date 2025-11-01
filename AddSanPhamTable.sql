-- Script thêm bảng SanPham và dữ liệu mẫu vào database DBuserSignupLogin
-- Chạy script này sau khi đã tạo database DBuserSignupLogin

USE DBuserSignupLogin;
GO

-- Tạo bảng SanPham nếu chưa tồn tại
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'SanPham')
BEGIN
    CREATE TABLE SanPham (
        MaSP INT IDENTITY(1,1) PRIMARY KEY,
        TenSP NVARCHAR(200) NOT NULL,
        LoaiSP NVARCHAR(100),
        GiaBan DECIMAL(18,2) NOT NULL,
        SoLuong INT DEFAULT 0,
        MoTa NVARCHAR(MAX)
    );
    PRINT 'Bảng SanPham đã được tạo thành công!';
END
ELSE
BEGIN
    PRINT 'Bảng SanPham đã tồn tại.';
    -- Xóa dữ liệu cũ nếu cần
    DELETE FROM SanPham;
    PRINT 'Đã xóa dữ liệu cũ trong bảng SanPham.';
END
GO

-- Thêm dữ liệu mẫu
INSERT INTO SanPham (TenSP, LoaiSP, GiaBan, SoLuong)
VALUES
(N'Bánh Quy Bơ Danisa', N'Bánh Quy', 120000, 50),
(N'Kẹo Sôcôla M&M', N'Kẹo', 35000, 100),
(N'Bánh Oreo Socola', N'Bánh', 28000, 80),
(N'Kẹo Dẻo Haribo', N'Kẹo Dẻo', 45000, 60),
(N'Bánh ChocoPie Orion', N'Bánh', 55000, 120);
GO

PRINT 'Đã thêm ' + CAST(@@ROWCOUNT AS VARCHAR(10)) + ' sản phẩm vào bảng SanPham.';
GO

-- Hiển thị kết quả
SELECT * FROM SanPham;
GO

