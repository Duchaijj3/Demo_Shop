<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Products,java.util.Map" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Giỏ Hàng</title>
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
                max-width: 1000px;
                margin: 0 auto;
            }
            
            .header {
                text-align: center;
                margin-bottom: 30px;
                padding: 20px;
                background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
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
                transition: all 0.3s ease;
            }
            
            .nav-btn:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(0,0,0,0.2);
                text-decoration: none;
                color: white;
            }
            
            .cart-summary {
                background: white;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 30px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.1);
                text-align: center;
            }
            
            .summary-item {
                display: inline-block;
                margin: 0 20px;
                padding: 15px;
                background: #f8f9fa;
                border-radius: 8px;
                min-width: 150px;
            }
            
            .summary-label {
                font-size: 0.9em;
                color: #6c757d;
                margin-bottom: 5px;
            }
            
            .summary-value {
                font-size: 1.5em;
                font-weight: 600;
                color: #2c3e50;
            }
            
            .total-amount {
                color: #e74c3c;
                font-size: 2em;
            }
            
            .cart-items {
                background: white;
                border-radius: 12px;
                padding: 20px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            }
            
            .cart-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }
            
            .cart-table th {
                background: #f8f9fa;
                padding: 15px;
                text-align: left;
                font-weight: 600;
                color: #495057;
                border-bottom: 2px solid #e9ecef;
            }
            
            .cart-table td {
                padding: 15px;
                border-bottom: 1px solid #e9ecef;
                vertical-align: middle;
            }
            
            .product-info {
                display: flex;
                align-items: center;
                gap: 15px;
            }
            
            .product-details h4 {
                color: #2c3e50;
                margin-bottom: 5px;
            }
            
            .product-details p {
                color: #6c757d;
                font-size: 0.9em;
            }
            
            .quantity-controls {
                display: flex;
                align-items: center;
                gap: 10px;
            }
            
            .quantity-input {
                width: 80px;
                padding: 8px;
                border: 2px solid #e9ecef;
                border-radius: 5px;
                text-align: center;
                font-size: 14px;
            }
            
            .quantity-input:focus {
                outline: none;
                border-color: #667eea;
            }
            
            .update-btn {
                background: #17a2b8;
                color: white;
                border: none;
                padding: 8px 15px;
                border-radius: 5px;
                cursor: pointer;
                font-size: 12px;
                transition: background-color 0.3s ease;
            }
            
            .update-btn:hover {
                background: #138496;
            }
            
            .remove-btn {
                background: #dc3545;
                color: white;
                border: none;
                padding: 8px 15px;
                border-radius: 5px;
                cursor: pointer;
                font-size: 12px;
                transition: background-color 0.3s ease;
            }
            
            .remove-btn:hover {
                background: #c82333;
            }
            
            .price {
                font-weight: 600;
                color: #e74c3c;
            }
            
            .subtotal {
                font-weight: 600;
                color: #2c3e50;
            }
            
            .empty-cart {
                text-align: center;
                padding: 50px;
                color: #6c757d;
            }
            
            .empty-cart h3 {
                margin-bottom: 15px;
                font-size: 1.5em;
            }
            
            .empty-cart p {
                margin-bottom: 25px;
                font-size: 1.1em;
            }
            
            .shop-now-btn {
                display: inline-block;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                text-decoration: none;
                padding: 15px 30px;
                border-radius: 8px;
                font-weight: 600;
                transition: all 0.3s ease;
            }
            
            .shop-now-btn:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(0,0,0,0.2);
                text-decoration: none;
                color: white;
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
                transition: all 0.3s ease;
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
                <h1>Giỏ Hàng</h1>
                <p>Quản lý sản phẩm trong giỏ hàng của bạn</p>
            </div>
            
            <div class="navigation">
                <a href="#" onclick="parent.returnToHome()" class="nav-btn">Về Trang Chủ</a>
                <a href="#" onclick="parent.loadContent('./ProductDisplayURL?service=displayProducts')" class="nav-btn">Tiếp tục Mua sắm</a>
                <a href="#" onclick="parent.loadContent('./CheckoutURL?service=showCheckout')" class="nav-btn" style="background: linear-gradient(135deg, #28a745 0%, #20c997 100%);">Thanh Toán</a>
            </div>
            
            <%
                Map<Integer, Integer> cart = (Map<Integer, Integer>) request.getAttribute("cart");
                Map<Integer, Products> productMap = (Map<Integer, Products>) request.getAttribute("productMap");
                Double totalAmount = (Double) request.getAttribute("totalAmount");
                
                if (cart != null && !cart.isEmpty() && productMap != null) {
            %>
                <div class="cart-summary">
                    <div class="summary-item">
                        <div class="summary-label">Số sản phẩm</div>
                        <div class="summary-value"><%= cart.size() %></div>
                    </div>
                    <div class="summary-item">
                        <div class="summary-label">Tổng số lượng</div>
                        <div class="summary-value">
                            <% 
                                int totalQuantity = 0;
                                for (Integer quantity : cart.values()) {
                                    totalQuantity += quantity;
                                }
                            %>
                            <%= totalQuantity %>
                        </div>
                    </div>
                    <div class="summary-item">
                        <div class="summary-label">Tổng tiền</div>
                        <div class="summary-value total-amount">$<%= String.format("%.2f", totalAmount) %></div>
                    </div>
                </div>
                
                <div class="cart-items">
                    <h3>Chi tiết giỏ hàng</h3>
                    <table class="cart-table">
                        <thead>
                            <tr>
                                <th>Sản phẩm</th>
                                <th>Giá</th>
                                <th>Số lượng</th>
                                <th>Thành tiền</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Map.Entry<Integer, Integer> entry : cart.entrySet()) { 
                                Products product = productMap.get(entry.getKey());
                                if (product != null) {
                                    int quantity = entry.getValue();
                                    double subtotal = product.getUnitPrice() * quantity;
                            %>
                                <tr>
                                    <td>
                                        <div class="product-info">
                                            <div class="product-details">
                                                <h4><%= product.getProductName() %></h4>
                                                <p>ID: <%= product.getProductID() %></p>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="price">$<%= String.format("%.2f", product.getUnitPrice()) %></td>
                                    <td>
                                        <form action="CartURL?service=updateQuantity" method="POST" style="display: inline;">
                                            <input type="hidden" name="productId" value="<%= product.getProductID() %>">
                                            <div class="quantity-controls">
                                                <input type="number" name="quantity" value="<%= quantity %>" min="1" 
                                                       class="quantity-input" required>
                                                <button type="submit" class="update-btn">Cập nhật</button>
                                            </div>
                                        </form>
                                    </td>
                                    <td class="subtotal">$<%= String.format("%.2f", subtotal) %></td>
                                    <td>
                                        <form action="CartURL?service=removeFromCart" method="POST" style="display: inline;">
                                            <input type="hidden" name="productId" value="<%= product.getProductID() %>">
                                            <button type="submit" class="remove-btn" 
                                                    onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này khỏi giỏ hàng?')">
                                                Xóa
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            <% } } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <div class="empty-cart">
                    <h3>Giỏ hàng trống</h3>
                    <p>Bạn chưa có sản phẩm nào trong giỏ hàng.</p>
                    <a href="#" onclick="parent.loadContent('./ProductDisplayURL?service=displayProducts')" class="shop-now-btn">
                        Mua sắm ngay
                    </a>
                </div>
            <% } %>
            
            <div class="back-link">
                <a href="#" onclick="parent.returnToHome()">Về Trang Chủ</a>
            </div>
        </div>
    </body>
</html>
