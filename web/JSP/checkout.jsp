<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Products,java.util.Map" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Thanh Toán</title>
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
                background-color: #f8f9fa;
                padding: 20px;
            }
            
            .container {
                max-width: 1200px;
                margin: 0 auto;
            }
            
            .header {
                text-align: center;
                margin-bottom: 30px;
                padding: 20px;
                background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
                color: white;
                border-radius: 10px;
            }
            
            .header h1 {
                font-size: 2.5em;
                margin-bottom: 10px;
            }
            
            .header p {
                font-size: 1.1em;
                opacity: 0.9;
            }
            
            .checkout-content {
                display: grid;
                grid-template-columns: 2fr 1fr;
                gap: 30px;
            }
            
            .shipping-form {
                background: white;
                border-radius: 12px;
                padding: 30px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            }
            
            .order-summary {
                background: white;
                border-radius: 12px;
                padding: 30px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.1);
                height: fit-content;
            }
            
            .form-group {
                margin-bottom: 20px;
            }
            
            .form-row {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 15px;
            }
            
            label {
                display: block;
                margin-bottom: 8px;
                color: #2c3e50;
                font-weight: 600;
            }
            
            input[type="text"], 
            input[type="date"], 
            select {
                width: 100%;
                padding: 12px;
                border: 2px solid #e9ecef;
                border-radius: 8px;
                font-size: 14px;
                
            }
            
            input[type="text"]:focus, 
            input[type="date"]:focus, 
            select:focus {
                outline: none;
                border-color: #28a745;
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
                background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
                color: white;
                width: 100%;
                padding: 15px;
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
            
            .navigation {
                margin-bottom: 30px;
                text-align: center;
            }
            
            .nav-btn {
                display: inline-block;
                padding: 12px 25px;
                margin: 0 10px;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                text-decoration: none;
                border-radius: 8px;
                font-weight: 600;
                
            }
            
            .nav-btn:hover {
                text-decoration: none;
                color: white;
            }
            
            .order-items {
                margin-bottom: 20px;
            }
            
            .order-item {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 10px 0;
                border-bottom: 1px solid #e9ecef;
            }
            
            .order-item:last-child {
                border-bottom: none;
            }
            
            .item-info h4 {
                color: #2c3e50;
                margin-bottom: 5px;
            }
            
            .item-info p {
                color: #6c757d;
                font-size: 0.9em;
            }
            
            .item-price {
                text-align: right;
            }
            
            .item-price .price {
                font-weight: 600;
                color: #e74c3c;
            }
            
            .item-price .quantity {
                color: #6c757d;
                font-size: 0.9em;
            }
            
            .total-section {
                border-top: 2px solid #e9ecef;
                padding-top: 20px;
                margin-top: 20px;
            }
            
            .total-row {
                display: flex;
                justify-content: space-between;
                margin-bottom: 10px;
            }
            
            .total-row.final {
                font-size: 1.2em;
                font-weight: 600;
                color: #28a745;
                border-top: 1px solid #e9ecef;
                padding-top: 10px;
            }
            
            .section-title {
                color: #2c3e50;
                font-size: 1.3em;
                font-weight: 600;
                margin-bottom: 20px;
                padding-bottom: 10px;
                border-bottom: 2px solid #e9ecef;
            }
            
            .back-link {
                text-align: center;
                margin-top: 30px;
            }
            
            .back-link a {
                color: #667eea;
                text-decoration: none;
                font-weight: 500;
                padding: 10px 20px;
                border: 2px solid #667eea;
                border-radius: 5px;
                
            }
            
            .back-link a:hover {
                background: #667eea;
                color: white;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h1>Thanh Toán</h1>
                <p>Hoàn tất đơn hàng của bạn</p>
            </div>
            
            <div class="navigation">
                <a href="#" onclick="parent.returnToHome()" class="nav-btn">Về Trang Chủ</a>
                <a href="#" onclick="parent.loadContent('./CartURL?service=showCart')" class="nav-btn">Quay lại Giỏ Hàng</a>
            </div>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error-message">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <div class="checkout-content">
                <div class="shipping-form">
                    <h2 class="section-title">Thông Tin Giao Hàng</h2>
                    
                    <form action="CheckoutURL?service=processCheckout" method="POST">
                        <div class="form-group">
                            <label for="shipName">Tên người nhận <span class="required">*</span></label>
                            <input type="text" id="shipName" name="shipName" required 
                                   placeholder="Nhập tên người nhận">
                        </div>
                        
                        <div class="form-group">
                            <label for="shipAddress">Địa chỉ giao hàng <span class="required">*</span></label>
                            <input type="text" id="shipAddress" name="shipAddress" required 
                                   placeholder="Nhập địa chỉ giao hàng">
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="shipCity">Thành phố <span class="required">*</span></label>
                                <input type="text" id="shipCity" name="shipCity" required 
                                       placeholder="Nhập thành phố">
                            </div>
                            <div class="form-group">
                                <label for="shipRegion">Khu vực</label>
                                <input type="text" id="shipRegion" name="shipRegion" 
                                       placeholder="Nhập khu vực (nếu có)">
                            </div>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="shipPostalCode">Mã bưu điện</label>
                                <input type="text" id="shipPostalCode" name="shipPostalCode" 
                                       placeholder="Nhập mã bưu điện">
                            </div>
                            <div class="form-group">
                                <label for="shipCountry">Quốc gia <span class="required">*</span></label>
                                <input type="text" id="shipCountry" name="shipCountry" required 
                                       placeholder="Nhập quốc gia">
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="requiredDate">Ngày giao hàng mong muốn</label>
                            <input type="date" id="requiredDate" name="requiredDate" 
                                   min="<%= java.time.LocalDate.now().plusDays(1) %>">
                        </div>
                        
                        <button type="submit" class="btn btn-primary">
                            Xác Nhận Đặt Hàng
                        </button>
                    </form>
                </div>
                
                <div class="order-summary">
                    <h2 class="section-title">Tóm Tắt Đơn Hàng</h2>
                    
                    <%
                        Map<Integer, Integer> cart = (Map<Integer, Integer>) request.getAttribute("cart");
                        Map<Integer, Products> productMap = (Map<Integer, Products>) request.getAttribute("productMap");
                        Double totalAmount = (Double) request.getAttribute("totalAmount");
                        
                        if (cart != null && !cart.isEmpty() && productMap != null) {
                    %>
                        <div class="order-items">
                            <% for (Map.Entry<Integer, Integer> entry : cart.entrySet()) { 
                                Products product = productMap.get(entry.getKey());
                                if (product != null) {
                                    int quantity = entry.getValue();
                                    double subtotal = product.getUnitPrice() * quantity;
                            %>
                                <div class="order-item">
                                    <div class="item-info">
                                        <h4><%= product.getProductName() %></h4>
                                        <p>ID: <%= product.getProductID() %></p>
                                    </div>
                                    <div class="item-price">
                                        <div class="price">$<%= String.format("%.2f", subtotal) %></div>
                                        <div class="quantity">Số lượng: <%= quantity %></div>
                                    </div>
                                </div>
                            <% } } %>
                        </div>
                        
                        <div class="total-section">
                            <div class="total-row">
                                <span>Tổng tiền hàng:</span>
                                <span>$<%= String.format("%.2f", totalAmount) %></span>
                            </div>
                            <div class="total-row">
                                <span>Phí vận chuyển:</span>
                                <span>$0.00</span>
                            </div>
                            <div class="total-row final">
                                <span>Tổng cộng:</span>
                                <span>$<%= String.format("%.2f", totalAmount) %></span>
                            </div>
                        </div>
                    <% } else { %>
                        <p>Không có sản phẩm nào trong giỏ hàng.</p>
                    <% } %>
                </div>
            </div>
            
            <div class="back-link">
                <a href="#" onclick="parent.returnToHome()">Về Trang Chủ</a>
            </div>
        </div>
    </body>
</html>

