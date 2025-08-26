<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Đặt Hàng Thành Công</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            
            body {
                font-family: Arial, sans-serif;
                background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 20px;
            }
            
            .success-container {
                background: white;
                border-radius: 15px;
                
                padding: 40px;
                width: 100%;
                max-width: 600px;
                text-align: center;
            }
            
            .success-icon {
                font-size: 4em;
                margin-bottom: 20px;
            }
            
            .success-header {
                margin-bottom: 30px;
            }
            
            .success-header h1 {
                color: #28a745;
                font-size: 2.5em;
                margin-bottom: 10px;
            }
            
            .success-header p {
                color: #6c757d;
                font-size: 1.1em;
            }
            
            .order-details {
                background: #f8f9fa;
                border-radius: 10px;
                padding: 20px;
                margin-bottom: 30px;
                border-left: 4px solid #28a745;
            }
            
            .order-details h3 {
                color: #2c3e50;
                margin-bottom: 15px;
            }
            
            .order-info {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 10px 0;
                border-bottom: 1px solid #e9ecef;
            }
            
            .order-info:last-child {
                border-bottom: none;
            }
            
            .order-info .label {
                font-weight: 600;
                color: #495057;
            }
            
            .order-info .value {
                color: #28a745;
                font-weight: 600;
            }
            
            .message {
                background: #d4edda;
                color: #155724;
                padding: 15px;
                border-radius: 8px;
                margin-bottom: 30px;
                border: 1px solid #c3e6cb;
            }
            
            .btn {
                padding: 12px 25px;
                border: none;
                border-radius: 8px;
                font-size: 16px;
                font-weight: 600;
                cursor: pointer;
                
                text-decoration: none;
                display: inline-block;
                text-align: center;
                margin: 0 10px;
            }
            
            .btn-primary {
                background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
                color: white;
            }
            
            .btn-primary:hover {
            }
            
            .btn-secondary {
                background: #6c757d;
                color: white;
            }
            
            .btn-secondary:hover {
                background: #5a6268;
            }
            
            .button-group {
                margin-top: 30px;
            }
            
            .next-steps {
                background: #e7f3ff;
                border: 1px solid #b3d9ff;
                border-radius: 8px;
                padding: 20px;
                margin-top: 30px;
                text-align: left;
            }
            
            .next-steps h4 {
                color: #0056b3;
                margin-bottom: 15px;
            }
            
            .next-steps ul {
                color: #0056b3;
                padding-left: 20px;
            }
            
            .next-steps li {
                margin-bottom: 8px;
            }
        </style>
    </head>
    <body>
        <div class="success-container">
            <div class="success-icon"></div>
            
            <div class="success-header">
                <h1>Đặt Hàng Thành Công!</h1>
                <p>Cảm ơn bạn đã mua sắm tại Northwind</p>
            </div>
            
            <% if (request.getAttribute("success") != null) { %>
                <div class="message">
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>
            
            <div class="order-details">
                <h3>Thông Tin Đơn Hàng</h3>
                
                <% if (request.getAttribute("orderId") != null) { %>
                    <div class="order-info">
                        <span class="label">Mã đơn hàng:</span>
                        <span class="value">#<%= request.getAttribute("orderId") %></span>
                    </div>
                <% } %>
                
                <div class="order-info">
                    <span class="label">Ngày đặt hàng:</span>
                    <span class="value"><%= java.time.LocalDate.now() %></span>
                </div>
                
                <div class="order-info">
                    <span class="label">Trạng thái:</span>
                    <span class="value">Đã xác nhận</span>
                </div>
            </div>
            
            <div class="next-steps">
                <h4>Những bước tiếp theo:</h4>
                <ul>
                    <li>Chúng tôi sẽ xử lý đơn hàng của bạn trong 24-48 giờ</li>
                    <li>Bạn sẽ nhận được email xác nhận với thông tin chi tiết</li>
                    <li>Đơn hàng sẽ được giao trong 3-5 ngày làm việc</li>
                    <li>Bạn có thể theo dõi trạng thái đơn hàng qua mã đơn hàng</li>
                </ul>
            </div>
            
            <div class="button-group">
                <a href="#" onclick="parent.returnToHome()" class="btn btn-primary">
                    Về Trang Chủ
                </a>
                <a href="#" onclick="parent.loadContent('./ProductDisplayURL?service=displayProducts')" class="btn btn-secondary">
                    Tiếp Tục Mua Sắm
                </a>
            </div>
        </div>
    </body>
</html>

