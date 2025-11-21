<%@ page contentType="text/html;charset=UTF-8" %>
<style>
    .web-footer-content {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 30px;
        max-width: 1200px;
        margin: 0 auto;
        padding-bottom: 30px;
    }
    .footer-section h4 {
        font-size: 16px;
        margin-bottom: 15px;
        color: #ecf0f1;
    }
    .footer-section p {
        font-size: 14px;
        line-height: 1.6;
        color: #bdc3c7;
    }
    .footer-section ul {
        list-style: none;
    }
    .footer-section ul li {
        margin-bottom: 8px;
    }
    .footer-section ul li a {
        color: #ecf0f1;
        text-decoration: none;
        transition: color 0.3s;
    }
    .footer-section ul li a:hover {
        color: #3498db;
    }
    .footer-bottom {
        border-top: 1px solid #555;
        padding-top: 20px;
        text-align: center;
        color: #95a5a6;
        font-size: 13px;
    }
    .footer-bottom a {
        color: #3498db;
        text-decoration: none;
    }
    .footer-bottom a:hover {
        text-decoration: underline;
    }
</style>

<div class="web-footer-content">
    <!-- About Section -->
    <div class="footer-section">
        <h4>About JPA Demo</h4>
        <p>
            JPA Demo là ứng dụng quản lý videos được xây dựng bằng Spring Boot
            và JPA. Giúp bạn học tập các khái niệm lập trình Java hiện đại.
        </p>
    </div>

    <!-- Quick Links -->
    <div class="footer-section">
        <h4>Quick Links</h4>
        <ul>
            <li><a href="/">Home</a></li>
            <li><a href="/categories">Categories</a></li>
            <li><a href="/videos">Videos</a></li>
            <li><a href="/info">About</a></li>
            <li><a href="/login">Login</a></li>
        </ul>
    </div>

    <!-- Resources -->
    <div class="footer-section">
        <h4>Resources</h4>
        <ul>
            <li><a href="https://spring.io" target="_blank">Spring Framework</a></li>
            <li><a href="https://hibernate.org" target="_blank">Hibernate JPA</a></li>
            <li><a href="https://maven.apache.org" target="_blank">Apache Maven</a></li>
            <li><a href="https://github.com" target="_blank">GitHub</a></li>
        </ul>
    </div>

    <!-- Contact -->
    <div class="footer-section">
        <h4>Contact</h4>
        <p>Email: <a href="mailto:info@jpademo.com" style="color: #ecf0f1;">info@jpademo.com</a></p>
        <p>Phone: +84 (0) 123 456 789</p>
        <p>Address: Ho Chi Minh City, Vietnam</p>
    </div>
</div>

<div class="footer-bottom">
    <p>&copy; 2024 JPA Demo Application. All Rights Reserved. |
    <a href="/privacy">Privacy Policy</a> |
    <a href="/terms">Terms of Service</a></p>
    <p>Version 1.0.0 | Built with <strong>Spring Boot 3.5.7</strong></p>
</div>

