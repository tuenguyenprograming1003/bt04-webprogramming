<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thông Tin - JPA Demo</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f5f5;
            color: #333;
        }
        .info-container {
            max-width: 900px;
            margin: 40px auto;
            padding: 20px;
        }
        .info-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 30px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .info-header h1 {
            font-size: 36px;
            margin-bottom: 10px;
        }
        .info-header p {
            font-size: 18px;
            opacity: 0.95;
        }
        .info-section {
            background-color: white;
            padding: 30px;
            margin-bottom: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .info-section h2 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 24px;
            border-bottom: 3px solid #667eea;
            padding-bottom: 10px;
        }
        .info-section p {
            line-height: 1.8;
            margin-bottom: 15px;
            color: #555;
        }
        .feature-list {
            list-style-position: inside;
            margin-left: 20px;
        }
        .feature-list li {
            margin: 10px 0;
            line-height: 1.6;
        }
        .tech-stack {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        .tech-item {
            background-color: #f0f0f0;
            padding: 15px;
            border-radius: 5px;
            border-left: 4px solid #667eea;
        }
        .tech-item h3 {
            color: #667eea;
            margin-bottom: 10px;
        }
        .cta-button {
            display: inline-block;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 30px;
            border-radius: 5px;
            text-decoration: none;
            margin-top: 20px;
            font-weight: 600;
            transition: transform 0.2s;
        }
        .cta-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
    </style>
</head>
<body>
    <div class="info-container">
        <!-- Header -->
        <div class="info-header">
            <h1>JPA Demo Application</h1>
            <p>Video Management Application with Spring Boot + JPA</p>
        </div>

        <!-- About Section -->
        <div class="info-section">
            <h2>About Application</h2>
            <p>
                JPA Demo is a modern web application built with <strong>Spring Boot 3.5.7</strong>
                and <strong>JPA/Hibernate</strong> as the data layer. The application provides a video management platform
                with user authentication system and category management.
            </p>
            <p>
                This project is designed for learning and practicing concepts of Spring Boot,
                JPA, RESTful APIs, and Spring Security.
            </p>
        </div>

        <!-- Features Section -->
        <div class="info-section">
            <h2>Key Features</h2>
            <ul class="feature-list">
                <li><strong>User Authentication:</strong> Registration and login with Spring Security</li>
                <li><strong>Category Management:</strong> Create, edit, delete video categories (Admin only)</li>
                <li><strong>Video Management:</strong> Manage video information in categories</li>
                <li><strong>Profile Management:</strong> Update personal information, upload profile picture</li>
                <li><strong>Authorization:</strong> Distinguish between Admin and User permissions</li>
                <li><strong>RESTful APIs:</strong> Các endpoint HTTP RESTful cho tất cả chức năng</li>
                <li><strong>File Upload:</strong> Hỗ trợ upload ảnh và lưu trữ trên server</li>
                <li><strong>Database:</strong> Hỗ trợ MySQL và H2 (để test)</li>
            </ul>
        </div>

        <!-- Technology Stack -->
        <div class="info-section">
            <h2>🛠️ Công Nghệ Sử Dụng</h2>
            <div class="tech-stack">
                <div class="tech-item">
                    <h3>Backend</h3>
                    <p>Spring Boot 3.5.7, Spring Data JPA, Hibernate ORM</p>
                </div>
                <div class="tech-item">
                    <h3>Security</h3>
                    <p>Spring Security, BCrypt Password Encoding</p>
                </div>
                <div class="tech-item">
                    <h3>Database</h3>
                    <p>MySQL 8.0+, H2 (Testing)</p>
                </div>
                <div class="tech-item">
                    <h3>Frontend</h3>
                    <p>JSP, Sitemesh 3, HTML/CSS</p>
                </div>
                <div class="tech-item">
                    <h3>Tools</h3>
                    <p>Maven, Lombok, Hibernate Validator</p>
                </div>
                <div class="tech-item">
                    <h3>API</h3>
                    <p>REST APIs, HTTP Basic Auth</p>
                </div>
            </div>
        </div>

        <!-- Architecture Section -->
        <div class="info-section">
            <h2>🏗️ Kiến Trúc Ứng Dụng</h2>
            <p>Ứng dụng tuân theo mô hình <strong>MVC (Model-View-Controller)</strong> với các lớp riêng biệt:</p>
            <ul class="feature-list">
                <li><strong>Entity Layer:</strong> Các đối tượng JPA (User, Category, Video)</li>
                <li><strong>Repository Layer:</strong> Truy cập dữ liệu thông qua Spring Data JPA</li>
                <li><strong>Service Layer:</strong> Business logic và xử lý logic</li>
                <li><strong>Controller Layer:</strong> REST Controllers xử lý HTTP requests</li>
                <li><strong>Security Config:</strong> Cấu hình Spring Security và phân quyền</li>
            </ul>
        </div>

        <!-- Getting Started Section -->
        <div class="info-section">
            <h2>🚀 Bắt Đầu Nhanh</h2>
            <p><strong>Yêu Cầu:</strong></p>
            <ul class="feature-list">
                <li>Java 17+</li>
                <li>MySQL 8.0+ (hoặc H2 để test)</li>
                <li>Maven 3.6+</li>
            </ul>
            <p><strong>Các Bước Chạy:</strong></p>
            <ul class="feature-list">
                <li>Clone project từ repository</li>
                <li>Cập nhật database configuration trong application.properties</li>
                <li>Chạy: <code>mvn clean package</code></li>
                <li>Chạy: <code>java -jar target/jpa-demo-0.0.1-SNAPSHOT.jar</code></li>
                <li>Truy cập: http://localhost:8080</li>
            </ul>
            <p><strong>Tài Khoản Test:</strong></p>
            <ul class="feature-list">
                <li>Username: admin | Password: admin (Admin account - tự động tạo khi khởi động)</li>
            </ul>
        </div>

        <!-- Documentation Link -->
        <div class="info-section">
            <h2>📚 Tài Liệu</h2>
            <p>
                Để biết thêm chi tiết về API endpoints, cấu hình và cách sử dụng,
                vui lòng tham khảo file README.md trong project.
            </p>
            <a href="/" class="cta-button">← Quay Lại Trang Chủ</a>
        </div>
    </div>
</body>
</html>

