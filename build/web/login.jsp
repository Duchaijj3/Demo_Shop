<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Login</title>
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
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
            }
            
            .login-container {
                background: white;
                padding: 40px;
                border-radius: 10px;
                
                width: 100%;
                max-width: 400px;
                text-align: center;
            }
            
            .login-header {
                margin-bottom: 30px;
            }
            
            .login-header h1 {
                color: #333;
                font-size: 28px;
                margin-bottom: 10px;
            }
            
            .login-header p {
                color: #666;
                font-size: 14px;
            }
            
            .form-group {
                margin-bottom: 20px;
                text-align: left;
            }
            
            .form-group label {
                display: block;
                margin-bottom: 8px;
                color: #333;
                font-weight: 500;
                font-size: 14px;
            }
            
            .form-group input {
                width: 100%;
                padding: 12px 15px;
                border: 2px solid #e1e5e9;
                border-radius: 5px;
                font-size: 16px;
                
            }
            
            .form-group input:focus {
                outline: none;
                border-color: #667eea;
            }
            
            .login-btn {
                width: 100%;
                padding: 12px;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                border: none;
                border-radius: 5px;
                font-size: 16px;
                font-weight: 500;
                cursor: pointer;
                
            }
            
            .login-btn:hover {
                
            }
            
            .error-message {
                background: #ff6b6b;
                color: white;
                padding: 10px;
                border-radius: 5px;
                margin-bottom: 20px;
                font-size: 14px;
            }
            
            .back-link {
                margin-top: 20px;
            }
            
            .back-link a {
                color: #667eea;
                text-decoration: none;
                font-size: 14px;
            }
            
            .back-link a:hover {
                text-decoration: underline;
            }
            
            .info-box {
                background: #f8f9fa;
                border: 1px solid #e9ecef;
                border-radius: 5px;
                padding: 15px;
                margin-bottom: 20px;
                text-align: left;
            }
            
            .info-box h4 {
                color: #495057;
                margin-bottom: 10px;
                font-size: 14px;
            }
            
            .info-box ul {
                color: #6c757d;
                font-size: 13px;
                line-height: 1.5;
                padding-left: 20px;
            }
        </style>
    </head>
    <body>
        <div class="login-container">
            <div class="login-header">
                <h1>Login</h1>
            </div>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error-message">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <div class="info-box">
                <ul>
                    <li><strong>Username:</strong> Enter your Last Name</li>
                    <li><strong>Password:</strong> Enter your First Name</li>
                </ul>
            </div>
            
            <form action="LoginURL?service=login" method="POST">
                <div class="form-group">
                    <label for="username">Last Name (Username):</label>
                    <input type="text" id="username" name="username" placeholder="Enter your last name" required>
                </div>
                
                <div class="form-group">
                    <label for="password">First Name (Password):</label>
                    <input type="text" id="password" name="password" placeholder="Enter your first name" required>
                </div>
                
                <button type="submit" class="login-btn">Login</button>
            </form>
            
            <div class="back-link">
                <a href="index.jsp">Back to Home</a> | 
                <a href="RegisterURL?service=showRegister">Create New Account</a>
            </div>
        </div>
    </body>
</html>
