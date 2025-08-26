<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Test Page</title>
        <meta charset="UTF-8">
        <style>
            body {
                font-family: Arial, sans-serif;
                padding: 20px;
                background-color: #f0f0f0;
            }
            .test-content {
                background: white;
                padding: 20px;
                border-radius: 8px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                text-align: center;
            }
            h1 {
                color: #333;
                margin-bottom: 20px;
            }
            p {
                color: #666;
                line-height: 1.6;
            }
        </style>
    </head>
    <body>
        <div class="test-content">
            <h1>🧪 Test Page</h1>
            <p>Nếu bạn thấy trang này, có nghĩa là iframe đang hoạt động bình thường!</p>
            <p>Đây là trang test để kiểm tra chức năng loadContent trong menu.</p>
            <p><strong>Timestamp:</strong> <%= new java.util.Date() %></p>
        </div>
    </body>
</html>
