<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<style>
    .admin-left nav {
        margin-top: 20px;
    }
    .admin-left nav ul {
        list-style: none;
    }
    .admin-left nav ul li {
        margin: 0;
    }
    .admin-left nav ul li a {
        display: flex;
        align-items: center;
        gap: 10px;
        color: #ecf0f1;
        text-decoration: none;
        padding: 12px 15px;
        border-radius: 4px;
        transition: all 0.3s;
        font-size: 15px;
    }
    .admin-left nav ul li a:hover {
        background-color: #34495e;
        color: #3498db;
        padding-left: 20px;
    }
    .admin-left .menu-group-title {
        color: #95a5a6;
        font-size: 12px;
        text-transform: uppercase;
        font-weight: 700;
        margin-top: 20px;
        margin-bottom: 10px;
        padding-left: 15px;
    }
    .admin-left .logo {
        padding: 15px;
        text-align: center;
        border-bottom: 1px solid #34495e;
        margin-bottom: 20px;
    }
    .admin-left .logo h3 {
        font-size: 18px;
        margin-bottom: 5px;
    }
    .admin-left .logo p {
        font-size: 12px;
        color: #95a5a6;
    }
</style>

<div class="admin-left">
    <!-- Logo/Brand -->
    <div class="logo">
        <h3>JPA Demo</h3>
        <p>Admin Panel v1.0</p>
    </div>

    <!-- Main Navigation -->
    <nav>
        <ul>
            <!-- Dashboard -->
            <li><a href="/admin/dashboard">Dashboard</a></li>

            <!-- Management Section -->
            <div class="menu-group-title">Quản Lý</div>
            <li><a href="/admin/users">Người Dùng</a></li>
            <li><a href="/admin/categories">Danh Mục</a></li>
            <li><a href="/admin/videos">Videos</a></li>

            <!-- System Section -->
            <div class="menu-group-title">Hệ Thống</div>
            <li><a href="/admin/settings">Cài Đặt</a></li>
            <li><a href="/admin/reports">Báo Cáo</a></li>
            <li><a href="/admin/logs">Logs</a></li>

            <!-- Tools Section -->
            <div class="menu-group-title">Công Cụ</div>
            <li><a href="/api/users">API Users</a></li>
            <li><a href="/api/categories">API Categories</a></li>
            <li><a href="/info">About App</a></li>
        </ul>
    </nav>
</div>

