# Hướng dẫn thêm bảng SanPham vào Entity Framework Model trong Visual Studio

## Bước 1: Mở Entity Framework Model Designer

1. Trong **Solution Explorer**, tìm file `Models/DBmodel.edmx`
2. **Double-click** vào file `DBmodel.edmx` để mở Entity Framework Designer

## Bước 2: Update Model từ Database

1. Trong Entity Framework Designer, **click chuột phải** vào vùng trống (không phải trên entity)
2. Chọn **"Update Model from Database..."** từ context menu

## Bước 3: Chọn bảng SanPham

1. Trong cửa sổ **Update Wizard**, chọn tab **"Refresh"**
2. Mở rộng node **"Tables"**
3. **Tích chọn** vào bảng `SanPham`
4. Click **"Finish"**

## Bước 4: Kiểm tra kết quả

Sau khi update xong, bạn sẽ thấy:
- Entity `SanPham` xuất hiện trong designer (cạnh entity `TBLUserInfo`)
- File `SanPham.cs` được tự động generate trong thư mục Models
- `DBmodel.Context.cs` được update với `DbSet<SanPham> SanPhams`

## Bước 5: Xác nhận các file được tạo

Kiểm tra các file sau đã có entity SanPham:

1. **Models/SanPham.cs** - Entity class cho SanPham
2. **Models/DBmodel.Context.cs** - Đã có `public virtual DbSet<SanPham> SanPhams { get; set; }`

## Sử dụng trong Controller

Sau khi update model, bạn có thể sử dụng trong Controller như sau:

```csharp
using UserSignupLogin.Models;

public class HomeController : Controller
{
    DBuserSignupLoginEntities db = new DBuserSignupLoginEntities();

    public ActionResult Index()
    {
        // Lấy danh sách sản phẩm
        var sanPhams = db.SanPhams.ToList();
        return View(sanPhams);
    }
}
```

## Lưu ý quan trọng

1. **Đảm bảo database đã có bảng SanPham** - Nếu chưa có, chạy script `AddSanPhamTable.sql` trước
2. **Connection String phải đúng** - Kiểm tra file `Web.config` đã cấu hình đúng connection string
3. **Rebuild Solution** - Sau khi update model, nên rebuild solution (Build > Rebuild Solution)
4. **Nếu gặp lỗi** - Có thể cần xóa và add lại entity, hoặc kiểm tra lại database connection

## Troubleshooting

### Lỗi: "The model has changed since the database was created"
- Xóa và tạo lại database
- Hoặc chạy migration

### Lỗi: Không thấy bảng SanPham trong Update Wizard
- Kiểm tra connection string trong Web.config
- Đảm bảo database `DBuserSignupLogin` đã có bảng `SanPham`
- Thử refresh connection: Right-click model > Update Model from Database

### Entity không được generate đúng
- Kiểm tra tên bảng trong database phải là `SanPham` (chính xác)
- Rebuild solution sau khi update model

