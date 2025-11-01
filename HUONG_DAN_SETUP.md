# Hướng dẫn Setup Database cho ứng dụng UserSignupLogin

## Yêu cầu hệ thống
- SQL Server (SQL Server Express, LocalDB, hoặc SQL Server đầy đủ)
- Visual Studio hoặc công cụ để mở và chạy ứng dụng ASP.NET MVC

## Các bước setup

### Cách 1: Sử dụng SQL Server Management Studio (SSMS)

1. **Mở SQL Server Management Studio**
   - Kết nối đến SQL Server instance của bạn

2. **Tạo database**
   - Mở file `CreateDatabase.sql` 
   - Chạy toàn bộ script trong SSMS
   - Script sẽ tự động tạo database `DBuserSignupLogin` và bảng `TBLUserInfo`

3. **Cập nhật Connection String** (nếu cần)
   - Mở file `Web.config`
   - Kiểm tra connection string trong phần `<connectionStrings>`
   - Nếu server name khác, thay đổi phần `data source`:
     - LocalDB: `(localdb)\MSSQLLocalDB`
     - SQL Server Express: `.\SQLEXPRESS`
     - SQL Server local: `.` hoặc `localhost`

### Cách 2: Sử dụng Command Line (sqlcmd)

1. **Mở Command Prompt hoặc PowerShell**
2. **Chạy lệnh:**
   ```cmd
   sqlcmd -S (localdb)\MSSQLLocalDB -i CreateDatabase.sql
   ```
   
   Hoặc nếu dùng SQL Server Express:
   ```cmd
   sqlcmd -S .\SQLEXPRESS -i CreateDatabase.sql
   ```

### Cách 3: Tạo database thủ công trong SSMS

1. **Tạo Database:**
   ```sql
   CREATE DATABASE DBuserSignupLogin;
   ```

2. **Tạo bảng:**
   ```sql
   USE DBuserSignupLogin;
   
   CREATE TABLE dbo.TBLUserInfo (
       IdUs INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
       UsernameUs VARCHAR(20) NULL,
       PasswordUs VARCHAR(255) NULL
   );
   ```

## Cấu hình Connection String

File `Web.config` đã được cấu hình mặc định cho LocalDB. Nếu bạn dùng SQL Server khác, chỉnh sửa connection string:

### LocalDB (Mặc định - phù hợp cho phát triển)
```
data source=(localdb)\MSSQLLocalDB
```

### SQL Server Express
```
data source=.\SQLEXPRESS
```

### SQL Server local
```
data source=.
```
hoặc
```
data source=localhost
```

### SQL Server với username/password
```
data source=.;user id=sa;password=YourPassword
```

## Kiểm tra kết nối

Sau khi setup xong, bạn có thể:

1. Mở ứng dụng trong Visual Studio
2. Chạy ứng dụng (F5)
3. Nếu có lỗi kết nối database, kiểm tra lại:
   - Database đã được tạo chưa?
   - Connection string đã đúng với server của bạn chưa?
   - SQL Server service đã chạy chưa?

## Troubleshooting

### Lỗi: "Cannot open database"
- Kiểm tra database đã được tạo chưa
- Kiểm tra connection string trong Web.config
- Đảm bảo SQL Server service đang chạy

### Lỗi: "Login failed"
- Kiểm tra Windows Authentication đã được bật
- Hoặc cập nhật connection string để dùng username/password

### Lỗi: "Server not found"
- Kiểm tra tên server trong connection string
- Đảm bảo SQL Server instance đang chạy
- Thử dùng `.` thay vì `(localdb)\MSSQLLocalDB`

