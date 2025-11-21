<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<style>
    .web-header-content {
        display: flex;
        justify-content: space-between;
        align-items: center;
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 20px;
    }
    .web-header-logo {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 24px;
        font-weight: 700;
    }
    .web-header-user {
        display: flex;
        align-items: center;
        gap: 15px;
    }
    .web-header-user a {
        color: white;
        text-decoration: none;
        font-weight: 600;
        padding: 8px 15px;
        border-radius: 4px;
        transition: background-color 0.3s;
    }
    .web-header-user a:hover {
        background-color: rgba(255,255,255,0.2);
    }
</style>

<div class="web-header-content">
    <div class="web-header-logo">
        JPA Demo
    </div>
    <div class="web-header-user">
        <a href="/login">Login</a>
        <a href="/register">Register</a>
    </div>
</div>

