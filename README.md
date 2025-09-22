# Springboot_CRUD


## 1. Tổng Quan Dự Án
- Hệ thống này được xây dựng như một công cụ quản trị nội bộ, cho phép người quản trị (Admin) có toàn quyền kiểm soát, cập nhật và quản lý các tài nguyên cốt lõi của website một cách tập trung, an toàn và hiệu quả. 

## 2. Các Tính Năng Chính 
- Hệ thống cung cấp một khu vực quản trị (Admin Panel) được bảo mật, bao gồm các module chức năng sau:
1. Quản lý Người dùng (Users):
Tạo, xem, chỉnh sửa và xóa tài khoản người dùng trong hệ thống.
Cung cấp công cụ tìm kiếm nhanh người dùng theo tên.
2. Quản lý Danh mục (Categories):
Tổ chức, phân loại nội dung hoặc sản phẩm một cách khoa học.
Cho phép thêm mới, cập nhật, xóa và tìm kiếm danh mục dễ dàng.
3. Quản lý Video:
Kiểm soát toàn bộ thư viện video của website.
Cho phép tải lên, chỉnh sửa thông tin (tiêu đề, mô tả) và xóa video.
Tích hợp chức năng tìm kiếm video theo tiêu đề.
Bảo mật & Phân quyền:
Được xây dựng trên nền tảng Spring Security vững chắc.
Chỉ những tài khoản được cấp quyền Admin mới có thể truy cập vào khu vực quản trị này. Mọi truy cập trái phép đều sẽ bị chặn.


## 3. Hướng Dẫn Sử Dụng 
Đây là hướng dẫn các thao tác cơ bản dành cho người quản trị viên.
### 3.1. Đăng nhập vào hệ thống
Mở trình duyệt web và truy cập vào đường dẫn: http://<your-domain>/login
Nhập tên đăng nhập (username) và mật khẩu (password) đã được cấp.
Nhấn nút "Đăng nhập" để vào trang quản trị chính (Dashboard).
### 3.2. Giao diện chính
- Sau khi đăng nhập, bạn sẽ thấy giao diện quản trị bao gồm:
Thanh điều hướng bên trái (Sidebar): Chứa các liên kết đến các mục quản lý chính như Quản lý Users, Quản lý Categories, Quản lý Videos.
Vùng làm việc chính: Hiển thị nội dung chi tiết của mục bạn đã chọn.
### 3.3. Các thao tác quản lý cơ bản
#### Quy trình quản lý cho Users, Categories, và Videos là hoàn toàn tương tự nhau.
- Dưới đây là ví dụ cho mục "Quản lý Danh mục":
1. Để xem danh sách và tìm kiếm:
Tại thanh điều hướng bên trái, chọn "Quản lý Categories".
Hệ thống sẽ hiển thị một bảng danh sách tất cả các danh mục hiện có.
Để tìm kiếm, nhập từ khóa vào ô "Tìm kiếm" và nhấn Enter.
2. Để thêm một mục mới:
Tại trang danh sách, nhấn vào nút "Thêm Mới".
Một biểu mẫu (form) sẽ hiện ra. Hãy điền đầy đủ các thông tin được yêu cầu.
Nhấn nút "Lưu" để hoàn tất.
3. Để chỉnh sửa một mục đã có:
Trong bảng danh sách, tìm đến mục bạn muốn thay đổi.
Nhấn vào biểu tượng "Sửa" (hình cây bút chì ✏️) ở hàng tương ứng.
Hệ thống sẽ hiển thị lại form với các thông tin cũ. Bạn chỉ cần chỉnh sửa lại và nhấn "Lưu".
4. Để xóa một mục:
Trong bảng danh sách, tìm đến mục bạn muốn xóa.
Nhấn vào biểu tượng "Xóa" (hình thùng rác 🗑️).
Hệ thống sẽ yêu cầu xác nhận. Nhấn "Đồng ý" để xóa vĩnh viễn.

## 4. Công Nghệ Sử Dụng
- Hệ thống được xây dựng trên các công nghệ hiện đại và đáng tin cậy:
1. Backend: Spring Boot, Spring Security, Spring Data JPA (Hibernate)
2. Frontend: JSP & JSTL
3. Database: Microsoft SQL Server
4. Server: Apache Tomcat (Embedded)

## 5. Ảnh minh họa : 
<img width="1919" height="803" alt="image" src="https://github.com/user-attachments/assets/bc841b53-586f-453f-9b24-f9be3fef8461" />
<img width="1919" height="646" alt="image" src="https://github.com/user-attachments/assets/23d66621-b48e-4f16-8497-be937d35d881" />
<img width="1914" height="924" alt="image" src="https://github.com/user-attachments/assets/b4f733b5-da02-42e4-8423-91b7ef344beb" />
<img width="1919" height="503" alt="image" src="https://github.com/user-attachments/assets/8d90a9ba-aff1-400f-b52a-5984d5e16301" />
<img width="1919" height="931" alt="image" src="https://github.com/user-attachments/assets/dc3c7cab-2e70-4b86-9651-436166094385" />



