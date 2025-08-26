<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Đăng Ký Tài Khoản</title>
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
                padding: 20px;
            }
            
            .register-container {
                background: white;
                border-radius: 15px;
                
                padding: 40px;
                width: 100%;
                max-width: 600px;
            }
            
            .header {
                text-align: center;
                margin-bottom: 30px;
            }
            
            .header h1 {
                color: #2c3e50;
                font-size: 2.5em;
                margin-bottom: 10px;
            }
            
            .header p {
                color: #7f8c8d;
                font-size: 1.1em;
            }
            
            .form-group {
                margin-bottom: 20px;
            }
            
            .form-row {
                display: flex;
                gap: 15px;
            }
            
            .form-row .form-group {
                flex: 1;
            }
            
            label {
                display: block;
                margin-bottom: 8px;
                color: #2c3e50;
                font-weight: 600;
            }
            
            input[type="text"], 
            input[type="email"], 
            input[type="tel"], 
            input[type="date"], 
            select, 
            textarea {
                width: 100%;
                padding: 12px;
                border: 2px solid #e9ecef;
                border-radius: 8px;
                font-size: 14px;
                
            }
            
            input[type="text"]:focus, 
            input[type="email"]:focus, 
            input[type="tel"]:focus, 
            input[type="date"]:focus, 
            select:focus, 
            textarea:focus {
                outline: none;
                border-color: #667eea;
            }
            
            .required {
                color: #e74c3c;
            }
            
            .error-message {
                background: #f8d7da;
                color: #721c24;
                padding: 12px;
                border-radius: 8px;
                margin-bottom: 20px;
                border: 1px solid #f5c6cb;
            }
            
            .success-message {
                background: #d4edda;
                color: #155724;
                padding: 12px;
                border-radius: 8px;
                margin-bottom: 20px;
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
            }
            
            .btn-primary {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
                display: flex;
                gap: 15px;
                justify-content: center;
                margin-top: 30px;
            }
            
            .info-section {
                background: #f8f9fa;
                padding: 15px;
                border-radius: 8px;
                margin-bottom: 20px;
                border-left: 4px solid #667eea;
            }
            
            .info-section h4 {
                color: #2c3e50;
                margin-bottom: 10px;
            }
            
            .info-section p {
                color: #6c757d;
                font-size: 14px;
                line-height: 1.5;
            }
            
            .field-note {
                font-size: 12px;
                color: #6c757d;
                margin-top: 5px;
            }
        </style>
    </head>
    <body>
        <div class="register-container">
            <div class="header">
                <h1>Đăng Ký Tài Khoản</h1>
                <p>Tạo tài khoản mới để truy cập hệ thống</p>
            </div>
            
            <div class="info-section">
                <h4>Hướng dẫn đăng ký</h4>
                <p><strong>Username:</strong> Sử dụng Họ (LastName) để đăng nhập<br>
                <strong>Password:</strong> Sử dụng Tên (FirstName) để đăng nhập</p>
            </div>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error-message">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <% if (request.getAttribute("success") != null) { %>
                <div class="success-message">
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>
            
            <form action="RegisterURL?service=register" method="POST">
                <div class="form-row">
                    <div class="form-group">
                        <label for="lastName">Họ <span class="required">*</span></label>
                        <input type="text" id="lastName" name="lastName" required 
                               placeholder="Nhập họ của bạn">
                        <div class="field-note">Sẽ được sử dụng làm Username</div>
                    </div>
                    <div class="form-group">
                        <label for="firstName">Tên <span class="required">*</span></label>
                        <input type="text" id="firstName" name="firstName" required 
                               placeholder="Nhập tên của bạn">
                        <div class="field-note">Sẽ được sử dụng làm Password</div>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="titleOfCourtesy">Danh xưng</label>
                        <select id="titleOfCourtesy" name="titleOfCourtesy">
                            <option value="">Chọn danh xưng</option>
                            <option value="Mr.">Mr.</option>
                            <option value="Ms.">Ms.</option>
                            <option value="Mrs.">Mrs.</option>
                            <option value="Dr.">Dr.</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="title">Chức danh</label>
                        <input type="text" id="title" name="title" 
                               placeholder="Ví dụ: Sales Representative">
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="birthDate">Ngày sinh</label>
                        <input type="date" id="birthDate" name="birthDate">
                    </div>
                    <div class="form-group">
                        <label for="hireDate">Ngày thuê</label>
                        <input type="date" id="hireDate" name="hireDate">
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="address">Địa chỉ</label>
                    <input type="text" id="address" name="address" 
                           placeholder="Nhập địa chỉ đầy đủ">
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="city">Thành phố</label>
                        <input type="text" id="city" name="city" 
                               placeholder="Nhập thành phố">
                    </div>
                    <div class="form-group">
                        <label for="region">Khu vực</label>
                        <input type="text" id="region" name="region" 
                               placeholder="Nhập khu vực">
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="postalCode">Mã bưu điện</label>
                        <input type="text" id="postalCode" name="postalCode" 
                               placeholder="Nhập mã bưu điện">
                    </div>
                    <div class="form-group">
                        <label for="country">Quốc gia</label>
                        <input type="text" id="country" name="country" 
                               placeholder="Nhập quốc gia">
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="homePhone">Số điện thoại</label>
                        <input type="tel" id="homePhone" name="homePhone" 
                               placeholder="Nhập số điện thoại">
                    </div>
                    <div class="form-group">
                        <label for="extension">Số máy nhánh</label>
                        <input type="text" id="extension" name="extension" 
                               placeholder="Nhập số máy nhánh">
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="notes">Ghi chú</label>
                    <textarea id="notes" name="notes" rows="3" 
                              placeholder="Nhập ghi chú (nếu có)"></textarea>
                </div>
                
                <div class="button-group">
                    <button type="submit" class="btn btn-primary">
                        Đăng Ký
                    </button>
                    <a href="login.jsp" class="btn btn-secondary">
                        Đã có tài khoản? Đăng nhập
                    </a>
                </div>
            </form>
        </div>
    </body>
</html>

