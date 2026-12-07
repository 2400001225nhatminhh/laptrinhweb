# Web Bán Trà Sữa — MilkTea House (ASP.NET Core 8 MVC + Entity Framework Core)

Ứng dụng Web bán trà sữa đơn giản phục vụ tiểu luận cuối kỳ môn Lập trình Web, sử dụng **ASP.NET Core MVC (.NET 8)**, **Entity Framework Core** và **SQL Server (`localhost`)**.

## 1. Cấu trúc thư mục
- `database/setup_webtrasua.sql`: File SQL khởi tạo toàn bộ CSDL `webtrasua` (5 bảng `Users`, `Products`, `CartItems`, `Orders`, `OrderDetails` cùng dữ liệu mẫu).
- `WebTraSua.sln`: File solution để mở bằng Visual Studio 2022+.
- `WebTraSua/`: Mã nguồn ứng dụng ASP.NET Core MVC (.NET 8).
  - `Data/AppDbContext.cs`: DbContext của Entity Framework Core.
  - `Models/`: Các lớp thực thể (`User`, `Product`, `CartItem`, `Order`, `OrderDetail`, `LoginViewModel`).
  - `Controllers/`: `AccountController`, `ProductsController`, `CartController`, `OrderController`.
  - `Views/`: Các giao diện tương ứng cho 5 màn hình chính.

## 2. Thiết lập Cơ sở dữ liệu (SQL Server)
- Server: `localhost`
- Database name: `webtrasua`
- Chạy file `database/setup_webtrasua.sql` trong **SQL Server Management Studio (SSMS)** hoặc qua dòng lệnh:
```powershell
sqlcmd -S localhost -E -C -f 65001 -i "database\setup_webtrasua.sql"
```

## 3. Chạy ứng dụng
Cách 1 — Mở `WebTraSua.sln` bằng Visual Studio và nhấn **F5**.

Cách 2 — Chạy bằng lệnh .NET CLI:
```powershell
dotnet run --project WebTraSua
```

## 4. Tài khoản đăng nhập mẫu
- `admin` / `123456`
- `khachhang` / `123456`

## 5. Các chức năng đã hoàn thiện
1. **Màn hình đăng nhập (`/Account/Login`)**: Xác thực từ bảng `Users` trong SQL Server.
2. **Màn hình danh sách sản phẩm (`/Products`)**: Hiển thị tên sản phẩm, giá tiền và nút xem giỏ hàng.
3. **Màn hình chi tiết sản phẩm (`/Products/Details/{id}`)**: Hiển thị tên sản phẩm, giá tiền, mô tả chi tiết, nút cho vào giỏ hàng và nút xem giỏ hàng.
4. **Màn hình giỏ hàng (`/Cart`)**: Hiển thị danh sách sản phẩm trong giỏ, giá tiền từng sản phẩm, nút gỡ bỏ từng sản phẩm, tổng tiền giỏ hàng và nút thanh toán.
5. **Màn hình hóa đơn (`/Order/Invoice/{id}`)**: Hiển thị sau khi thanh toán gồm danh sách sản phẩm đã thanh toán, giá tiền từng sản phẩm và tổng tiền thanh toán.
