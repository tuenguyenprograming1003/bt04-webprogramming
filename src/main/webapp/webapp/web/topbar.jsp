<%@ page contentType="text/html;charset=UTF-8" %>
<style>
    .topbar {
        background-color: #f0f0f0;
        padding: 15px 20px;
        border-bottom: 1px solid #ddd;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .topbar-left {
        display: flex;
        gap: 20px;
        flex: 1;
    }
    .topbar-item {
        display: flex;
        align-items: center;
        gap: 8px;
        font-size: 14px;
        color: #666;
    }
    .topbar-item strong {
        color: #333;
    }
    .topbar-right {
        display: flex;
        gap: 20px;
    }
    .topbar-search {
        display: flex;
        gap: 8px;
    }
    .topbar-search input {
        padding: 8px 12px;
        border: 1px solid #ddd;
        border-radius: 4px;
        width: 250px;
    }
    .topbar-search button {
        padding: 8px 15px;
        background-color: #667eea;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }
    .topbar-search button:hover {
        background-color: #764ba2;
    }
</style>

<div class="topbar">
    <div class="topbar-left">
        <div class="topbar-item">
            <strong>Version:</strong> 1.0.0
        </div>
        <div class="topbar-item">
            <strong>Updated:</strong> Nov 2024
        </div>
        <div class="topbar-item">
            <strong>Status:</strong> Active
        </div>
    </div>
    <div class="topbar-right">
        <div class="topbar-search">
            <form method="GET" action="/search" style="display: flex; gap: 8px;">
                <input type="text" name="q" placeholder="Tìm kiếm videos...">
                <button type="submit">Find</button>
            </form>
        </div>
    </div>
</div>

