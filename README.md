# 📱 Ứng dụng Quản lý Bàn - Flutter (Clean Architecture)

Ứng dụng Flutter mô phỏng quy trình **đăng nhập** và **hiển thị danh sách bàn** sau khi đăng nhập thành công. Ứng dụng được xây dựng dựa trên mô hình **Clean Architecture**, đảm bảo tính dễ bảo trì, kiểm thử và mở rộng.

---

## ✨ Tính năng chính

### 1. 🔑 Trang Đăng nhập (Login Page)

#### 🖼️ Màn hình Đăng nhập
![Màn hình Đăng nhập](assets/screenshots/login.png)

* **Trường nhập liệu:**
    * **Email**
    * **Password**
* **Nút hành động:** **Đăng nhập**
* **Quy tắc hợp lệ (Validation):**
    * **Email** không được để trống.
    * **Password** không được để trống.

#### 🔄 Xử lý Đăng nhập

1.  Khi nhấn **Đăng nhập**:
    * Hiển thị trạng thái **Loading**.
    * Vô hiệu hóa (**Disable**) nút Đăng nhập.
    * Thực hiện gọi **Mock API**.

2.  **Kết quả:**
    * **Thành công:** Chuyển hướng sang **Home Page**.
    * **Thất bại:** Hiển thị thông báo lỗi: **"Email hoặc mật khẩu không đúng"**.

#### 📝 Mock Data (Dữ liệu Giả lập)
| Trường | Giá trị |
| :--- | :--- |
| **Email** | `demo@demo.com` |
| **Password** | `123456` |

---

### 2. 🏠 Trang Chủ (Home Page)

#### 🖼️ Màn hình Home
![Màn hình Home](assets/screenshots/home.png)

#### 🤝 Thông tin Chào mừng
Sau khi đăng nhập thành công, hiển thị lời chào cá nhân hóa:

> **Xin chào! Phở Quỳnh**

#### 📋 Danh sách Bàn (Table List)

Hiển thị danh sách các bàn (table) cùng với **trạng thái** hiện tại của chúng.

| Trạng thái Bàn | Mô tả |
| :--- | :--- |
| **Bàn trống** | Sẵn sàng phục vụ khách. |
| **Chờ món** | Đã gọi món, đang chờ bếp xử lý. |
| **Đủ món** | Đã phục vụ đủ món cho khách. |

#### 📝 Ví dụ Hiển thị
* Bàn 01 — **Bàn trống**
* Bàn 02 — **Chờ món**
* Bàn 03 — **Đủ món**
* ...