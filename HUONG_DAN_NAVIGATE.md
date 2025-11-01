# Hướng Dẫn Navigate (Điều Hướng) Giữa Các Trang trong ASP.NET MVC

## 📋 Tổng Quan

Có nhiều cách để điều hướng giữa các trang trong ASP.NET MVC. Dưới đây là các phương pháp phổ biến:

## 🔹 Cách 1: Sử dụng `@Html.ActionLink` (Trong Razor View)

Đây là cách phổ biến nhất để tạo link điều hướng trong Razor view:

```csharp
@Html.ActionLink("Text hiển thị", "ActionName", "ControllerName", new { id = 123 }, new { @class = "css-class" })
```

**Ví dụ:**
```csharp
@Html.ActionLink("Trang chủ", "Index", "Home")
@Html.ActionLink("Chi tiết", "Details", "Home", new { id = 5 }, null)
@Html.ActionLink("Đăng nhập", "Login", "Home", null, new { @class = "nav-link" })
```

**Tham số:**
- Tham số 1: Text hiển thị trên link
- Tham số 2: Tên Action trong Controller
- Tham số 3: Tên Controller
- Tham số 4: Route values (object chứa các tham số như id, query string...)
- Tham số 5: HTML attributes (object chứa class, style, onclick...)

## 🔹 Cách 2: Sử dụng `RedirectToAction` (Trong Controller)

Sử dụng khi bạn muốn redirect sau khi xử lý logic:

```csharp
return RedirectToAction("ActionName", "ControllerName", new { id = 123 });
```

**Ví dụ:**
```csharp
// Sau khi đăng nhập thành công
return RedirectToAction("Index", "Home");

// Sau khi xóa thành công
return RedirectToAction("Index", "Home", new { message = "Deleted" });

// Redirect với area
return RedirectToAction("Index", "Home", new { area = "Admin" });
```

## 🔹 Cách 3: Sử dụng JavaScript `window.location.href`

Sử dụng khi cần điều hướng từ JavaScript (như onclick, AJAX callback...):

```javascript
// Điều hướng thông thường (lưu vào history)
window.location.href = '/Home/Details/5';

// Điều hướng không lưu vào history (không thể quay lại bằng nút back)
window.location.replace('/Home/Details/5');

// Điều hướng với query string
window.location.href = '/Home/Search?keyword=test&page=1';
```

**Ví dụ trong code:**
```javascript
function viewDetails(maSP) {
    window.location.href = '/Home/Details/' + maSP;
}
```

## 🔹 Cách 4: Sử dụng `<a>` tag với URL trực tiếp

```html
<a href="/Home/Index">Trang chủ</a>
<a href="/Home/Details/5">Chi tiết sản phẩm</a>
<a href="@Url.Action("Details", "Home", new { id = 5 })">Chi tiết</a>
```

## 🔹 Cách 5: Sử dụng `@Url.Action` để tạo URL

Tạo URL mà không tạo tag `<a>`:

```csharp
@Url.Action("Details", "Home", new { id = 5 })
// Kết quả: "/Home/Details/5"

// Sử dụng với form action
<form action="@Url.Action("Login", "Home")" method="post">
    ...
</form>

// Sử dụng trong JavaScript
<script>
    var detailsUrl = '@Url.Action("Details", "Home")';
    window.location.href = detailsUrl + '/' + productId;
</script>
```

## 🔹 Cách 6: Navigate bằng Form Submit

Sử dụng khi submit form:

```csharp
@using (Html.BeginForm("ActionName", "ControllerName", FormMethod.Post))
{
    // Form content
    <input type="submit" value="Submit" />
}
```

## 📝 Ví Dụ Thực Tế Trong Ứng Dụng

### 1. Navigation Bar (trong _Layout.cshtml)
```csharp
@Html.ActionLink("🏠 Trang chủ", "Index", "Home", new { area = "" }, new { @class = "nav-link" })
@Html.ActionLink("🔐 Đăng nhập", "Login", "Home", new { area = "" }, new { @class = "nav-link" })
```

### 2. Redirect sau khi đăng nhập (trong Controller)
```csharp
if (checkLogin != null)
{
    Session["UsernameSS"] = checkLogin.UsernameUs;
    return RedirectToAction("Index", "Home");
}
```

### 3. Navigate từ JavaScript (trong View)
```javascript
function viewDetails(maSP) {
    window.location.href = '/Home/Details/' + maSP;
}
```

### 4. Link quay lại (trong Details.cshtml)
```csharp
@Html.ActionLink("← Quay lại danh sách", "Index", "Home")
```

## ⚠️ Lưu Ý Quan Trọng

1. **URL Routing**: Mặc định URL có format: `/{Controller}/{Action}/{id}`
   - Ví dụ: `/Home/Index`, `/Home/Details/5`

2. **Query String**: Có thể truyền thêm tham số
   ```csharp
   @Html.ActionLink("Tìm kiếm", "Search", "Home", new { keyword = "test", page = 1 }, null)
   // URL: /Home/Search?keyword=test&page=1
   ```

3. **Area**: Nếu có Area, cần chỉ định rõ
   ```csharp
   @Html.ActionLink("Admin", "Index", "Home", new { area = "Admin" }, null)
   ```

4. **JavaScript vs Server-side**: 
   - `Html.ActionLink` và `RedirectToAction` là server-side, render trước khi gửi về browser
   - `window.location.href` là client-side, chạy trên browser

## 🎯 Best Practices

1. ✅ Sử dụng `Html.ActionLink` cho các link trong view (type-safe, dễ maintain)
2. ✅ Sử dụng `RedirectToAction` trong Controller sau khi xử lý POST request
3. ✅ Sử dụng JavaScript navigation khi cần điều hướng động (như onclick, AJAX)
4. ✅ Luôn sử dụng named routes để code dễ đọc và maintain
5. ✅ Xử lý null/error cases khi navigate với parameters

## 📚 Tài Liệu Tham Khảo

- [ASP.NET MVC Routing](https://docs.microsoft.com/en-us/aspnet/mvc/overview/older-versions-1/controllers-and-routing/asp-net-mvc-routing-overview-cs)
- [ASP.NET MVC ActionLink](https://docs.microsoft.com/en-us/dotnet/api/system.web.mvc.html.linkextensions.actionlink)

