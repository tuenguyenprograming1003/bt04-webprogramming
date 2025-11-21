<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<style>
    .admin-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        width: 100%;
    }
    .admin-header-title {
        font-size: 22px;
        font-weight: 700;
        color: white;
    }
    .admin-header-user {
        display: flex;
        align-items: center;
        gap: 15px;
    }
    .admin-header-user span {
        font-size: 14px;
    }
    .logout-btn {
        background-color: #e74c3c;
        color: white;
        border: none;
        padding: 8px 15px;
        border-radius: 4px;
        cursor: pointer;
        font-weight: 600;
        transition: background-color 0.3s;
    }
    .logout-btn:hover {
        background-color: #c0392b;
    }
</style>

<div class="admin-header">
    <div class="admin-header-title">Admin Dashboard</div>
    <div class="admin-header-user">
        <span>Welcome, Admin</span>
        <form action="/logout" method="post" style="display: inline;">
            <button type="submit" class="logout-btn">Logout</button>
        </form>
    </div>
</div>

