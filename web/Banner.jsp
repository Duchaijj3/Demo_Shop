<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Lấy thông tin session
    String userName = (String) session.getAttribute("userName");
    Boolean isLoggedIn = (Boolean) session.getAttribute("isLoggedIn");
    if (isLoggedIn == null) isLoggedIn = false;
%>
<style>
    .banner {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 15px 20px;
        
    }
    
    .banner-top {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 15px;
        padding-bottom: 10px;
        border-bottom: 1px solid rgba(255,255,255,0.3);
    }
    
    .student-info {
        font-size: 1.1em;
        font-weight: 500;
    }
    
    .welcome-text {
        font-size: 1.1em;
        font-weight: 500;
    }
    
    .banner-bottom {
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 30px;
    }
    
    .nav-link {
        color: white;
        text-decoration: none;
        padding: 8px 15px;
        border-radius: 5px;
        
        font-weight: 500;
    }
    
    .nav-link:hover {
        text-decoration: none;
    }
    
    .user-info {
        display: flex;
        align-items: center;
        gap: 15px;
    }
    
    .logout-btn {
        background-color: #dc3545;
        color: white;
        border: none;
        padding: 8px 15px;
        border-radius: 5px;
        cursor: pointer;
        text-decoration: none;
        font-weight: 500;
        
    }
    
    .logout-btn:hover {
        background-color: #c82333;
        text-decoration: none;
    }
</style>

<div class="banner">
    <div class="banner-top">
        <div class="student-info">HE187046 Nguyễn Huy Đức</div>
        <div class="welcome-text">
            <% if (isLoggedIn) { %>
                Welcome: <%= userName %>
            <% } else { %>
                Welcome: Guest
            <% } %>
        </div>
    </div>
    
    <div class="banner-bottom">
        <% if (isLoggedIn) { %>
            <a href="LoginURL?service=logout" class="logout-btn">Logout</a>
            <a href="#" onclick="parent.loadContent('./CartURL?service=showCart')" class="nav-link">Show Cart</a>
        <% } else { %>
            <a href="login.jsp" class="nav-link">Login</a>
        <% } %>
        <a href="RegisterURL?service=showRegister" class="nav-link">Register</a>
    </div>
</div>
