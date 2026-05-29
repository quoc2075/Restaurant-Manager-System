# Restaurant Manager System

Hệ thống quản lý nhà hàng trực tuyến — đặt món, quản lý đơn hàng, thực đơn và báo cáo doanh thu. Dự án xây dựng bằng **Java Servlet/JSP**, **MySQL** và triển khai trên **Apache Tomcat**.

Repository: [quoc2075/Restaurant-Manager-System](https://github.com/quoc2075/Restaurant-Manager-System)

## Tính năng chính

### Khách hàng (`customer`)
- Đăng ký / đăng nhập
- Xem thực đơn theo danh mục
- Giỏ hàng, thanh toán (giao hàng / tại bàn)
- Theo dõi lịch sử và chi tiết đơn hàng

### Nhân viên (`employee`)
- Xem và lọc đơn theo trạng thái (`pending`, `processing`, `completed`, …)
- Cập nhật trạng thái đơn hàng
- Gọi món tại bàn (`/staff/call-order`)
- Menu phục vụ dine-in (`/staff/dinein/menu`)

### Quản trị (`admin`)
- Quản lý người dùng (thêm, sửa, xóa, bật/tắt tài khoản)
- Quản lý món ăn và danh mục
- Quản lý đơn hàng (xem chi tiết qua AJAX)
- Báo cáo: đơn hôm nay, doanh thu, thống kê theo tháng/năm

## Công nghệ

| Thành phần | Phiên bản / Ghi chú |
|------------|---------------------|
| Java | 17 |
| Servlet API | 4.0 |
| Server | Apache Tomcat 9 |
| Cơ sở dữ liệu | MySQL (`restaurant_management`) |
| View | JSP + JSTL |
| JSON (admin) | Google Gson |

## Cấu trúc thư mục

```
QLNH/
└── QLNH/                    # Eclipse Dynamic Web Project
    ├── src/
    │   ├── controller/      # Servlet (login, menu, cart, order, admin, …)
    │   ├── dao/             # Truy cập MySQL
    │   ├── filter/          # AuthFilter, RoleFilter
    │   ├── model/           # User, Order, MenuItem, …
    │   └── util/            # DBConnection, SessionUtils, PasswordUtils
    └── WebContent/
        ├── assets/          # CSS, JS
        ├── views/           # JSP theo vai trò
        └── WEB-INF/web.xml
```

## Yêu cầu hệ thống

- JDK 17+
- Apache Tomcat 9
- MySQL 8.x (hoặc tương thích)
- Eclipse IDE for Enterprise Java and Web Developers (khuyến nghị)

## Cài đặt

### 1. Clone repository

```bash
git clone https://github.com/quoc2075/Restaurant-Manager-System.git
cd Restaurant-Manager-System
```

### 2. Cơ sở dữ liệu

Tạo database tên `restaurant_management` và các bảng tương ứng (ví dụ: `users`, `roles`, `menu_items`, `categories`, `orders`, `order_details`, `tables`, …).

Cấu hình kết nối trong `QLNH/src/util/DBConnection.java`:

```java
private static final String URL = "jdbc:mysql://localhost:3306/restaurant_management?...";
private static final String USER = "root";
private static final String PASSWORD = ""; // đổi mật khẩu MySQL của bạn
```

### 3. Thư viện (đặt trong `WEB-INF/lib` trên Tomcat hoặc Build Path của Eclipse)

- `mysql-connector-j` (MySQL JDBC)
- `jstl` (JSP Standard Tag Library)
- `gson` (dùng trong `AdminServlet` cho API JSON)

### 4. Import & chạy trên Eclipse

1. **File → Import → Existing Projects into Workspace** → chọn thư mục `QLNH/QLNH`
2. Cấu hình **Apache Tomcat v9.0** làm runtime server
3. Add các JAR ở mục 3 vào **Java Build Path** / `WEB-INF/lib`
4. **Run on Server** → truy cập ví dụ: `http://localhost:8080/QLNH/login`

### 5. Vai trò người dùng

Sau khi đăng nhập, hệ thống chuyển hướng theo `role_name` trong database:

| Vai trò | Đường dẫn chính |
|---------|------------------|
| `admin` | `/admin` |
| `employee` | `/employee` |
| `customer` | `/menu` |

`AuthFilter` bảo vệ toàn bộ ứng dụng; `RoleFilter` phân quyền theo URL (`/admin`, `/employee`, `/menu`, `/cart`, `/order`).

## API / Servlet chính

| URL | Mô tả |
|-----|--------|
| `/login`, `/register`, `/logout` | Xác thực |
| `/menu` | Thực đơn khách hàng |
| `/cart` | Giỏ hàng |
| `/order` | Đặt hàng & lịch sử |
| `/admin` | Quản trị (users, menu, orders, reports) |
| `/employee` | Xử lý đơn nhân viên |
| `/staff/call-order` | Gọi món tại bàn |
| `/staff/dinein/menu` | Menu dine-in cho nhân viên |

## Lưu ý bảo mật

- `PasswordUtils` hiện lưu/so sánh mật khẩu dạng **plain text** — chỉ phù hợp môi trường học tập/demo. Nên dùng BCrypt hoặc tương đương khi triển khai thực tế.
- Không commit mật khẩu database thật lên GitHub; cấu hình cục bộ trong `DBConnection.java`.

## Tác giả

**quoc2075**

## Giấy phép

Dự án phục vụ mục đích học tập / đồ án. Thêm file `LICENSE` nếu bạn muốn khai báo giấy phép mã nguồn mở cụ thể.
