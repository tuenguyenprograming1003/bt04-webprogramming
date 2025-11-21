<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JPA Demo - Video Management</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            color: #333;
        }
        .web-container {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        header {
            background-color: #007bff;
            color: white;
            padding: 15px 0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        nav {
            background-color: #0056b3;
            padding: 12px 20px;
        }
        nav ul {
            list-style: none;
            display: flex;
            gap: 30px;
        }
        nav ul li a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            transition: opacity 0.3s;
        }
        nav ul li a:hover {
            opacity: 0.8;
        }
        main {
            flex: 1;
            max-width: 1200px;
            width: 100%;
            margin: 30px auto;
            padding: 0 20px;
        }
        .content-wrapper {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        footer {
            background-color: #333;
            color: white;
            padding: 30px 20px;
            text-align: center;
            margin-top: auto;
        }
        footer p {
            margin: 5px 0;
            font-size: 14px;
        }
        .footer-links {
            margin-top: 15px;
        }
        .footer-links a {
            color: #007bff;
            text-decoration: none;
            margin: 0 15px;
        }
        .footer-links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="web-container">
        <!-- Header -->
        <header>
            <jsp:include page="/webapp/web/header.jsp" />
        </header>

        <!-- Navigation -->
        <nav>
            <jsp:include page="/webapp/web/navbar.jsp" />
        </nav>

        <!-- Main Content -->
        <main>
            <div class="content-wrapper">
                <jsp:doBody />
            </div>
        </main>

        <!-- Footer -->
        <footer>
            <jsp:include page="/webapp/web/footer.jsp" />
        </footer>
    </div>
</body>
</html>

