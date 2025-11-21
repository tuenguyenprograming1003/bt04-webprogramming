<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<style>
    nav {
        display: flex;
        justify-content: flex-start;
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 20px;
    }
    nav ul {
        display: flex;
        gap: 0;
        width: 100%;
    }
    nav ul li {
        margin: 0;
    }
    nav ul li a {
        display: block;
        padding: 15px 20px;
        color: white;
        text-decoration: none;
        font-weight: 500;
        transition: background-color 0.3s;
    }
    nav ul li a:hover {
        background-color: rgba(0,0,0,0.1);
    }
    nav ul li a.active {
        background-color: rgba(0,0,0,0.2);
        border-bottom: 3px solid #fff;
    }
</style>

<nav>
    <ul>
        <li><a href="/" class="active">Home</a></li>
        <li><a href="/categories">Categories</a></li>
        <li><a href="/videos">Videos</a></li>
        <li><a href="/info">About</a></li>
    </ul>
</nav>

