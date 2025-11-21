<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>❌ Lỗi - JPA Demo</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .error-container {
            background-color: white;
            padding: 50px 40px;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            text-align: center;
            max-width: 600px;
        }
        .error-code {
            font-size: 80px;
            font-weight: 700;
            color: #e74c3c;
            margin-bottom: 20px;
        }
        .error-title {
            font-size: 28px;
            color: #333;
            margin-bottom: 20px;
        }
        .error-message {
            font-size: 16px;
            color: #666;
            margin-bottom: 30px;
            line-height: 1.6;
        }
        .error-details {
            background-color: #f5f5f5;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 30px;
            text-align: left;
            max-height: 300px;
            overflow-y: auto;
            font-size: 12px;
            color: #666;
            font-family: monospace;
        }
        .back-button {
            display: inline-block;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 30px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
            transition: transform 0.2s;
        }
        .back-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        .home-button {
            display: inline-block;
            background-color: #95a5a6;
            color: white;
            padding: 12px 30px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
            margin-left: 10px;
            transition: background-color 0.3s;
        }
        .home-button:hover {
            background-color: #7f8c8d;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-code"><%= pageContext.getAttribute("jakarta.servlet.error.status_code") %></div>

        <div class="error-title">Error Occurred</div>

        <div class="error-message">
            <%
                String message = (String) pageContext.getAttribute("jakarta.servlet.error.message");
                if (message == null) {
                    message = "The page you requested could not be found.";
                }
            %>
            <%= message %>
        </div>

        <% if (exception != null) { %>
        <div class="error-details">
            <strong>Error Details:</strong><br/>
            <%= exception.getMessage() != null ? exception.getMessage() : exception.toString() %>
        </div>
        <% } %>

        <div>
            <a href="javascript:history.back()" class="back-button">Go Back</a>
            <a href="/" class="home-button">Home</a>
        </div>
    </div>
</body>
</html>

