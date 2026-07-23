# S-Mall - Sàn Thương Mại Điện Tử Thông Minh & Hệ Thống Gợi Ý AI

[![Java 21](https://img.shields.io/badge/Java-21-orange.svg?style=for-the-badge&logo=openjdk)](https://www.oracle.com/java/)
[![Spring Boot 3.4.3](https://img.shields.io/badge/Spring%20Boot-3.4.3-brightgreen.svg?style=for-the-badge&logo=springboot)](https://spring.io/projects/spring-boot)
[![Microsoft SQL Server](https://img.shields.io/badge/Database-SQL%20Server-red.svg?style=for-the-badge&logo=microsoftsqlserver)](https://www.microsoft.com/sql-server)
[![Redis Caching](https://img.shields.io/badge/Cache-Redis-dc382d.svg?style=for-the-badge&logo=redis)](https://redis.io/)
[![Groq AI](https://img.shields.io/badge/AI-Groq%20LLaMA%203.3-purple.svg?style=for-the-badge&logo=openai)](https://groq.com/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](#license)

> **S-Mall** không chỉ là một trang thương mại điện tử thông thường. Đây là hệ thống sàn thương mại điện tử thế hệ mới được thiết kế theo kiến trúc MVC nâng cao, tích hợp **Trợ lý Trí tuệ Nhân tạo AI Agent (Groq LLaMA 3.3 70B)** có khả năng tự động thực thi hành động, **Hệ thống Hộ chiếu Đơn hàng QR (Order Passport)**, **Engine Gợi ý AI Thời gian thực**, **Giao tiếp Real-time qua WebSocket** và **Hệ thống Caching đa tầng Redis**.

---

## 🚀 6 Điểm Đột Phá & Khác Biệt So Với Các Dự Án Thông Thường

### 1. Trợ lý AI Agent Tự Động Thực Thi Hành Động (Autonomous AI Agent & Function Calling)
* **Khác biệt**: Hầu hết các dự án chỉ dừng lại ở Chatbot hỏi đáp thông tin cơ bản. S-Mall tích hợp **SMall AI Assistant** (sử dụng mô hình LLaMA 3.3 70B qua Groq Cloud) có khả năng hiểu ngữ cảnh người bán và **tự động thực thi hành động vào Hệ thống (Function Calling / Tool Execution)**.
* **Ví dụ thực tế**: Khi người bán ra lệnh: *"Tạo cho khách hàng Quân voucher 200k"*, AI Agent sẽ tự động phân tích khách hàng, gọi hàm nghiệp vụ và khởi tạo mã Voucher thành công trực tiếp vào Database mà không cần người bán phải thao tác thủ công qua form điền.

### 2. Mô Hình Hộ Chiếu Đơn Hàng & Tra Cứu Mã QR (Order Passport System)
* **Khác biệt**: Thay vì chỉ quản lý đơn hàng dạng bảng danh sách truyền thống, S-Mall xây dựng cơ chế **Hộ chiếu Đơn hàng (Order Passport)** độc lập (`/order/passport/...`) đi kèm mã QR Code động (ZXing Library).
* **Ứng dụng**: Shipper, Người bán và Khách hàng có thể dùng điện thoại hoặc máy tính quét mã QR Hộ chiếu để truy xuất tức thì lịch sử vận chuyển, trạng thái thanh toán và thông tin xác thực đơn hàng một cách minh bạch, bảo mật.

### 3. Thuật Toán Gợi Ý Sản Phẩm AI (AI Recommendation Engine) & Benchmark Tải Cao
* **Khác biệt**: Tích hợp module AI Recommendation gợi ý sản phẩm cá nhân hóa theo thời gian thực dựa trên phân tích phiên làm việc (Session/Principal ID) và thuật toán phân trang ngầm (`/api/recommendations/more`).
* **Tối ưu Hiệu năng**: Kết hợp Redis Caching cho đáp ứng latency siêu thấp. Dự án đi kèm **Bộ kịch bản kiểm thử tải cao (Stress Testing Suite)** gồm Script Python đa luồng và Apache JMeter để đo lường Throughput, Latency P50/P90/P99 và tỷ lệ lỗi khi có hàng ngàn user truy cập đồng thời.

### 4. Hệ Thống Xếp Hạng Khách Hàng Thân Thiết (Customers Leaderboard)
* **Khác biệt**: Tự động tính toán điểm thưởng và phân hạng khách hàng VIP (Kim Cương, Vàng, Bạc) dựa trên tổng chi tiêu tích lũy.
* **Giao diện Độc đáo**: Thiết kế bục vinh danh Top 3 Khách hàng VIP trực quan trên Kênh Người bán (Seller Center), giúp chủ gian hàng dễ dàng nhận diện và đưa ra các chính sách chăm sóc khách hàng đặc biệt.

### 5. Kiến Trúc Chat Real-time Đa Nền Tảng (STOMP / WebSocket Dual Engine)
* **Khác biệt**: Cung cấp 2 trải nghiệm trò chuyện đồng bộ thời gian thực:
  - **Client Chat Widget**: Khung chat bong bóng nhỏ ở góc màn hình giúp người mua có thể vừa lướt xem hàng vừa nhắn tin trao đổi với Shop.
  - **Seller Chat Center**: Trung tâm quản lý tin nhắn chuyên nghiệp dạng ứng dụng desktop cho chủ gian hàng.
  - Tự động cập nhật số tin nhắn chưa đọc (Unread Badge) trên Header tức thì mà không cần tải lại trang.

### 6. Xử Lý Bảo Mật Chuyên Sâu & Giải Quyết Triệt Đề Lỗi Spring Security 6
* **Khác biệt**: Khắc phục triệt để lỗi lặp chuyển hướng kinh điển `ERR_TOO_MANY_REDIRECTS` khi kết hợp **Spring Boot 3 / Spring Security 6 với View Engine JSP** bằng cách cấu hình cấp quyền đặc thù cho `DispatcherType.FORWARD`.
* **Xác thực 2 lớp**: Tích hợp gửi mã OTP xác minh đăng ký qua Email (Gmail SMTP) và mã hóa mật khẩu chuẩn BCryptPasswordEncoder.

---

## 🖼️ Minh Họa & Hình Ảnh Sản Phẩm

### Phân hệ Khách hàng (Client Portal)

| Giao diện Trang chủ (Home Page) | Trang Chi tiết Sản phẩm (Product Detail) |
| :---: | :---: |
| ![Trang chủ S-Mall](image.png) | ![Trang chi tiết sản phẩm](image-2.png) |

| Thanh toán qua Mã QR Code (ZXing QR Generator) | Cửa sổ Chat Trực tuyến Khách hàng (Client Chat Widget) |
| :---: | :---: |
| ![Thanh toán QR Code](image-11.png) | ![Client Chat Widget](image-6.png) |

---

### Phân hệ Quản trị & Người bán (Seller Center & Admin)

| Quản lý Đơn hàng (Order Management) | Hộ chiếu Đơn hàng & Tra cứu QR (Order Passport) |
| :---: | :---: |
| ![Quản lý đơn hàng](image-4.png) | ![Hộ chiếu đơn hàng QR](image-5.png) |

| Giao diện Chat Người bán (Seller Chat Center) | Xếp hạng Khách hàng Thân thiết (Customers Leaderboard) |
| :---: | :---: |
| ![Seller Chat Center](image-7.png) | ![Xếp hạng khách hàng](image-8.png) |

| Trợ lý Trí tuệ Nhân tạo (SMall AI Assistant - Tự động tạo Voucher qua câu lệnh) |
| :---: |
| ![SMall AI Assistant](image-9.png) |

---

## 🏗️ Kiến Trúc Dự Án (Project Architecture)

### 1. Sơ đồ Tổng quan Hệ thống (System Overview)

```
                       +-----------------------------------+
                       |   Client Browser / Mobile Web     |
                       +-----------------------------------+
                                         |
                                  HTTP / STOMP WS
                                         v
                       +-----------------------------------+
                       |    Spring Security 6 & Filter     |
                       +-----------------------------------+
                                         |
         +-------------------------------+-------------------------------+
         |                               |                               |
         v                               v                               v
+------------------+           +------------------+           +------------------+
| Client Controller|           | Seller Controller|           |  API Controller  |
+------------------+           +------------------+           +------------------+
         |                               |                               |
         +-------------------------------+-------------------------------+
                                         |
                                Business Services
                                         |
         +-------------------+-----------+-----------+-------------------+
         |                   |                       |                   |
         v                   v                       v                   v
+-----------------+ +------------------+   +------------------+ +------------------+
| Recommendation  | |  SMall AI Agent  |   |  Redis Service   | |   Mail Service   |
|     Engine      | |   (Groq LLaMA)   |   | (Cache/Session)  | |    (SMTP OTP)    |
+-----------------+ +------------------+   +------------------+ +------------------+
         |                   |                       |                   |
         v                   v                       v                   v
+--------------------------------------------------------------------------------+
|                   Microsoft SQL Server 2019/2022 (JPA / Hibernate)             |
+--------------------------------------------------------------------------------+
```

### 2. Luồng xử lý Gợi ý Sản phẩm (AI Recommendation Flow)

```mermaid
sequenceDiagram
    autonumber
    actor User as Người dùng
    participant Client as Frontend (JSP/JS)
    participant Controller as RecommendationApiController
    participant Service as RecommendationService
    participant Cache as Redis Cache
    participant DB as SQL Server DB

    User->>Client: Cuộn trang / Bấm "Xem thêm"
    Client->>Controller: GET /api/recommendations/more?page=0&size=18
    Controller->>Service: getPaginatedRecommendations(identifier, page, size)
    Service->>Cache: Kiểm tra Cache Recommendation
    alt Data có trong Cache (Cache Hit)
        Cache-->>Service: Trả về danh sách ProductDTO
    else Data không có trong Cache (Cache Miss)
        Service->>DB: Truy vấn thuật toán gợi ý dữ liệu
        DB-->>Service: Dữ liệu sản phẩm thô
        Service->>Cache: Ghi kết quả vào Redis Cache
    end
    Service-->>Controller: Dữ liệu RecommendationResponse
    Controller-->>Client: HTTP 200 OK (JSON)
    Client-->>User: Hiển thị sản phẩm mượt mà
```

### 3. Sơ đồ Cấu trúc Phân tầng (Layered Architecture)

```
VN.NGUYENTHANHDAT.DU_AN_SPRINGMVC
├── 📁 config           # Cấu hình Spring Security, Redis, WebSocket, Mail, WebMvc
├── 📁 controller       # API & Page Controllers (Client, Admin, Seller, Auth, Profile)
├── 📁 dto              # Data Transfer Objects (ProductDTO, RecommendationResponse,...)
├── 📁 entity           # JPA Entities (User, Product, Order, Category, UserProfile,...)
├── 📁 repository       # Spring Data JPA Repositories
├── 📁 service          # Business Logic, AI Services & UploadService
├── 📁 validator        # Custom Input Validators
└── 📁 task             # Scheduled Background Tasks
```

---

## 💻 Công Nghệ Sử Dụng (Tech Stack)

| Hạng mục | Công nghệ / Thư viện | Mức độ / Phiên bản |
| :--- | :--- | :--- |
| **Language** | Java | `Java 21 LTS` |
| **Core Framework** | Spring Boot | `3.4.3` (Spring MVC, Spring Data JPA) |
| **Security** | Spring Security | `6.x` (BCrypt, Session Management) |
| **Database** | Microsoft SQL Server | `2019 / 2022 / SQLEXPRESS` |
| **Caching & Session** | Redis & Spring Session | `spring-boot-starter-data-redis` |
| **AI Integration** | Groq LLaMA 3.3 70B & Recommendation API | Custom AI Agent & Recommendation Engine |
| **View Engine** | JSP & JSTL | Jakarta Servlet JSP JSTL |
| **Real-time** | WebSocket | STOMP Messaging |
| **Notification** | Spring Mail | OTP Verification |
| **QR Code** | ZXing Core & JavaSE | `3.5.3` |
| **Testing & Benchmark**| Python 3 & Apache JMeter | `benchmark_recommendation.py` & `.jmx` |

---

## 🔑 Hướng Dẫn Tạo API Key & Cấu Hình Dịch Vụ

Để ứng dụng vận hành đầy đủ mọi tính năng (AI Agent, Gửi OTP qua Email, Redis, SQL Server), bạn cần chuẩn bị các API Key và dịch vụ theo hướng dẫn bên dưới:

### 1. Tạo API Key cho Groq AI Agent (`groq.api.key`)
Trợ lý AI Agent trong Seller Center sử dụng mô hình **LLaMA 3.3 70B** thông qua dịch vụ Groq Cloud để xử lý ngôn ngữ tự nhiên.
1. Truy cập trang quản trị Groq Console: [https://console.groq.com](https://console.groq.com)
2. Đăng ký/Đăng nhập tài khoản.
3. Chuyển đến mục **API Keys** -> Chọn **Create API Key**.
4. Sao chép chuỗi Key có dạng `gsk_...` và dán vào thuộc tính `groq.api.key` trong file `application.properties`.

### 2. Tạo Mật Khẩu Ứng Dụng Gmail SMTP (`spring.mail.password`)
Tính năng đăng ký tài khoản cần gửi mã xác thực OTP qua Email.
1. Đăng nhập tài khoản Gmail của bạn trên trình duyệt.
2. Truy cập cài đặt Bảo mật tài khoản Google: [https://myaccount.google.com/security](https://myaccount.google.com/security)
3. Bật tính năng **Xác minh 2 bước (2-Step Verification)** nếu chưa bật.
4. Tìm kiếm từ khóa **"App Passwords" (Mật khẩu ứng dụng)** hoặc truy cập: [https://myaccount.google.com/apppasswords](https://myaccount.google.com/apppasswords).
5. Đặt tên ứng dụng (ví dụ: `S-Mall OTP`) và nhấn **Tạo (Create)**.
6. Sao chép chuỗi mã 16 ký tự được cấp (ví dụ: `ejvypkvpeaxrbegl`) và dán vào thuộc tính `spring.mail.password`.

---

## 📝 File Cấu Hình Mẫu (`application.properties`)

Tạo file `src/main/resources/application.properties` dựa theo nội dung mẫu bên dưới:

```properties
# ----------------------------------------------------
# 1. APPLICATION & SERVER CONFIGURATION
# ----------------------------------------------------
spring.application.name=spring_mvc
server.servlet.encoding.charset=UTF-8
server.servlet.encoding.enabled=true
server.servlet.encoding.force=true

# Địa chỉ IP máy chủ dùng cho mã QR thanh toán trên điện thoại
app.server-ip=192.168.1.5

# ----------------------------------------------------
# 2. DATABASE CONFIGURATION (MICROSOFT SQL SERVER)
# ----------------------------------------------------
spring.datasource.url=jdbc:sqlserver://localhost:1433;databaseName=mvc;encrypt=true;trustServerCertificate=true;sendStringParametersAsUnicode=true
spring.datasource.username=sa
spring.datasource.password=30042005
spring.datasource.driver-class-name=com.microsoft.sqlserver.jdbc.SQLServerDriver

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false
spring.jpa.properties.hibernate.format_sql=false
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.SQLServerDialect

# ----------------------------------------------------
# 3. SECURITY & REMEMBER-ME CONFIGURATION
# ----------------------------------------------------
s-mall.remember-me.key=S-Mall-Secret-Key-2024-@#!$
spring.security.user.name=nguyenthanhdat
spring.security.user.password=30042005

# ----------------------------------------------------
# 4. EMAIL OTP CONFIGURATION (GMAIL SMTP)
# ----------------------------------------------------
spring.mail.host=smtp.gmail.com
spring.mail.port=587
spring.mail.username=your-email@gmail.com
spring.mail.password=your-16-digit-app-password
spring.mail.properties.mail.smtp.auth=true
spring.mail.properties.mail.smtp.starttls.enable=true

# ----------------------------------------------------
# 5. REDIS CACHE & SESSION CONFIGURATION
# ----------------------------------------------------
spring.session.store-type=redis
spring.data.redis.host=localhost
spring.data.redis.port=6379

# ----------------------------------------------------
# 6. FILE UPLOAD LIMIT CONFIGURATION
# ----------------------------------------------------
spring.servlet.multipart.max-file-size=50MB
spring.servlet.multipart.max-request-size=50MB

# ----------------------------------------------------
# 7. GROQ AI AGENT CONFIGURATION
# ----------------------------------------------------
groq.api.key=gsk_your_groq_api_key_here
groq.api.model=llama-3.3-70b-versatile
groq.api.url=https://api.groq.com/openai/v1/chat/completions
```

---

## 🚀 Hướng Dẫn Cài Đặt & Khởi Chạy Dự Án (Getting Started)

### 1. Yêu cầu Tiền đề (Prerequisites)
- **Java Development Kit (JDK)**: Phiên bản 21 LTS trở lên.
- **Maven**: Phiên bản 3.8+
- **Database**: Microsoft SQL Server (đang chạy cổng 1433, tài khoản `sa`).
- **Redis Server**: Đã cài đặt và khởi chạy trên cổng 6379.
- **Thư mục lưu trữ**: Tạo sẵn thư mục lưu ảnh vật lý `E:/s-mall/storage/images/`.

---

### 2. Các Bước Cài Đặt Chi Tiết

#### Bước 1: Clone dự án từ GitHub
```bash
git clone https://github.com/NguyenThanhDat3004/S-Mall.git
cd S-Mall
```

#### Bước 2: Chuẩn bị Cơ sở dữ liệu SQL Server
Tạo một Database trống tên `mvc` trong Microsoft SQL Server Management Studio (SSMS):
```sql
CREATE DATABASE mvc;
```

#### Bước 3: Cấu hình file `application.properties`
Cập nhật file `src/main/resources/application.properties` với thông tin Database, Redis, Mail App Password và Groq API Key của bạn.

#### Bước 4: Biên dịch ứng dụng bằng Maven
```bash
mvn clean package -DskipTests
```

#### Bước 5: Khởi chạy Ứng dụng
```bash
mvn spring-boot:run
```
> Ứng dụng sẽ khởi chạy tại địa chỉ: **`http://localhost:8080`**

---

## 📊 Đo Lường Hiệu Năng (Performance Benchmarking)

Dự án cung cấp sẵn kịch bản kiểm thử tải cao (Stress Testing) cho API gợi ý `/api/recommendations/more`:

### 1. Chạy Benchmark bằng Script Python
Script giả lập **100 người dùng đồng thời** gửi **2,000 requests** với các Session ngẫu nhiên:

```bash
python benchmark_recommendation.py
```

**Các chỉ số đo lường thu được:**
- **Throughput (RPS)**: Số lượng request xử lý thành công / giây.
- **Latency (P50, P90, P95, P99)**: Thời gian phản hồi theo phân vị.
- **Error Rate**: Tỷ lệ lỗi dưới áp lực tải.

### 2. Chạy Benchmark bằng Apache JMeter
Mở file `recommendation_benchmark.jmx` bằng Apache JMeter để xem báo cáo chi tiết theo đồ thị.

---

## ⚠️ Khắc Phục Lỗi Thường Gặp (Troubleshooting)

### Lỗi ERR_TOO_MANY_REDIRECTS trên trang /login
* **Nguyên nhân**: Trong Spring Boot 3 / Spring Security 6, yêu cầu chuyển tiếp nội bộ (Internal Forward) từ Controller đến View JSP bị kiểm tra quyền dẫn đến vòng lặp vô tận.
* **Giải pháp**: Đã được xử lý trong `SecurityConfig.java` bằng cách cấp quyền công khai cho kiểu `DispatcherType.FORWARD`:
  ```java
  .authorizeHttpRequests(auth -> auth
      .dispatcherTypeMatchers(DispatcherType.FORWARD).permitAll()
      .requestMatchers("/login", "/register", "/css/**", "/js/**").permitAll()
      .anyRequest().authenticated()
  )
  ```

---

## 📝 Giấy Phép (License)

Dự án được phân phối theo giấy phép **MIT License**. Bạn có thể tự do sử dụng và phát triển.

---

Designed & Developed by **Nguyen Thanh Dat**
