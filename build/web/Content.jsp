<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Lấy thông tin session
    Boolean isLoggedIn = (Boolean) session.getAttribute("isLoggedIn");
    if (isLoggedIn == null) isLoggedIn = false;
    String userName = (String) session.getAttribute("userName");
%>
<div id="content-area">
    <% if (isLoggedIn) { %>
        <div class="welcome-message">

            <div class="user-info-box">
                <h4>Thông tin tài khoản:</h4>
                <ul style="text-align: left; max-width: 600px; margin: 20px auto; line-height: 1.8;">
                    <li><strong>Trạng thái:</strong> Đã đăng nhập</li>
                    <li><strong>Tên người dùng:</strong> <%= userName %></li>
                    <li><strong>Quyền truy cập:</strong> Employee</li>
                </ul>
            </div>
            
            <div class="navigation-buttons">
                <h4>Chức năng chính:</h4>
                <div class="button-group">
                    <a href="#" onclick="loadContent('./ProductDisplayURL?service=displayProducts')" class="nav-btn primary">
                        Xem Sản Phẩm
                    </a>
                    <a href="#" onclick="loadContent('./CartURL?service=showCart')" class="nav-btn secondary">
                        Giỏ Hàng
                    </a>
                </div>
            </div>
            

        </div>
    <% } else { %>
        <div class="welcome-message">

            
            <div class="login-required-box">
                <h4>Yêu cầu đăng nhập:</h4>
                <p>
                    Để truy cập các chức năng quản lý, vui lòng 
                    <a href="login.jsp" style="color: #667eea; font-weight: bold;">đăng nhập</a> 
                    vào hệ thống.
                </p>
            </div>
            

        </div>
    <% } %>
</div>

<style>
    .welcome-message {
        text-align: center;
        padding: 20px;
        max-width: 800px;
        margin: 0 auto;
    }
    
    .welcome-message h3 {
        color: #333;
        margin-bottom: 20px;
        font-size: 24px;
    }
    
    .welcome-message p {
        color: #666;
        line-height: 1.6;
        margin-bottom: 20px;
        font-size: 16px;
    }
    
    .welcome-message ul {
        background: #f8f9fa;
        border-radius: 8px;
        padding: 20px;
        border: 1px solid #e9ecef;
    }
    
    .user-info-box {
        background: #e8f5e8;
        border: 1px solid #c3e6c3;
        border-radius: 8px;
        padding: 20px;
        margin: 20px 0;
    }
    
    .user-info-box h4 {
        color: #155724;
        margin-bottom: 15px;
    }
    
    .navigation-buttons {
        background: #f8f9fa;
        border: 1px solid #e9ecef;
        border-radius: 8px;
        padding: 20px;
        margin: 20px 0;
    }
    
    .navigation-buttons h4 {
        color: #495057;
        margin-bottom: 20px;
        font-size: 18px;
    }
    
    .button-group {
        display: flex;
        gap: 20px;
        justify-content: center;
        flex-wrap: wrap;
    }
    
    .nav-btn {
        display: inline-block;
        padding: 15px 30px;
        border-radius: 8px;
        text-decoration: none;
        font-weight: 600;
        font-size: 16px;
        transition: all 0.3s ease;
        border: none;
        cursor: pointer;
    }
    
    .nav-btn.primary {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
    }
    
    .nav-btn.secondary {
        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        color: white;
    }
    
    .nav-btn:hover {
        text-decoration: none;
        color: white;
    }
    
    .login-required-box {
        background: #fff3cd;
        border: 1px solid #ffeaa7;
        border-radius: 8px;
        padding: 20px;
        margin: 20px 0;
    }
    
    .login-required-box h4 {
        color: #856404;
        margin-bottom: 15px;
    }
    
    .login-required-box p {
        color: #856404;
        margin-bottom: 15px;
    }
    
    .login-info {
        background: white;
        border-radius: 6px;
        padding: 15px;
        margin-top: 15px;
    }
    
    .login-info h5 {
        color: #495057;
        margin-bottom: 10px;
        font-size: 16px;
    }
    
    .login-info ul {
        background: #f8f9fa;
        border-radius: 6px;
        padding: 15px;
        border: 1px solid #e9ecef;
    }
</style>
