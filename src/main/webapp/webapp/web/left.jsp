<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<style>
    .web-left {
        margin-top: 20px;
    }
    .sidebar-widget {
        background-color: white;
        padding: 20px;
        margin-bottom: 20px;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .sidebar-widget h3 {
        color: #667eea;
        margin-bottom: 15px;
        font-size: 18px;
        border-bottom: 2px solid #667eea;
        padding-bottom: 10px;
    }
    .widget-list {
        list-style: none;
    }
    .widget-list li {
        margin-bottom: 10px;
    }
    .widget-list li a {
        color: #333;
        text-decoration: none;
        display: block;
        padding: 8px 10px;
        border-radius: 4px;
        transition: background-color 0.3s;
    }
    .widget-list li a:hover {
        background-color: #f0f0f0;
        color: #667eea;
    }
    .widget-box {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 20px;
        border-radius: 8px;
        text-align: center;
        margin-bottom: 20px;
    }
    .widget-box h3 {
        color: white;
        border-bottom: 2px solid rgba(255,255,255,0.3);
        margin-bottom: 15px;
    }
    .widget-box p {
        font-size: 14px;
        line-height: 1.6;
        margin-bottom: 15px;
    }
    .widget-box .btn {
        display: inline-block;
        background-color: white;
        color: #667eea;
        padding: 10px 20px;
        border-radius: 4px;
        text-decoration: none;
        font-weight: 600;
        transition: background-color 0.3s;
    }
    .widget-box .btn:hover {
        background-color: #f0f0f0;
    }
</style>

<div class="web-left">
    <!-- Categories Widget -->
    <div class="sidebar-widget">
        <h3>Categories</h3>
        <ul class="widget-list">
            <li><a href="/categories">Xem Tất Cả</a></li>
            <li><a href="/categories?sort=popular">Phổ Biến</a></li>
            <li><a href="/categories?sort=latest">Mới Nhất</a></li>
        </ul>
    </div>

    <!-- Featured Widget -->
    <div class="sidebar-widget">
        <h3>Featured</h3>
        <ul class="widget-list">
            <li><a href="/videos?featured=true">Videos Hot</a></li>
            <li><a href="/videos?trending=true">Xu Hướng</a></li>
            <li><a href="/videos?top-rated=true">Top Rated</a></li>
        </ul>
    </div>

    <!-- Call to Action Widget -->
    <div class="widget-box">
        <h3>Get Started</h3>
        <p>Tham gia cộng đồng JPA Demo và chia sẻ videos của bạn!</p>
        <a href="/register" class="btn">Đăng Ký</a>
    </div>

    <!-- Resources Widget -->
    <div class="sidebar-widget">
        <h3>Resources</h3>
        <ul class="widget-list">
            <li><a href="/info">Về Ứng Dụng</a></li>
            <li><a href="https://github.com" target="_blank">GitHub</a></li>
            <li><a href="https://spring.io" target="_blank">Spring Docs</a></li>
            <li><a href="https://hibernate.org" target="_blank">Hibernate</a></li>
        </ul>
    </div>
</div>

