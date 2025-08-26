<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Products,java.util.Vector,java.util.Map" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Danh sách Sản phẩm</title>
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
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
                background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
                color: white;
                text-decoration: none;
                border-radius: 8px;
                font-weight: 600;
                
            }
            
            .nav-btn:hover {
                text-decoration: none;
                color: white;
            }
            
            .products-grid {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
                gap: 20px;
                margin-bottom: 30px;
            }
            
            .product-card {
                background: white;
                border-radius: 12px;
                padding: 20px;
                
                
            }
            
            .product-card:hover {
                
                
            }
            
            .product-header {
                border-bottom: 2px solid #e9ecef;
                padding-bottom: 15px;
                margin-bottom: 15px;
            }
            
            .product-name {
                font-size: 1.3em;
                font-weight: 600;
                color: #2c3e50;
                margin-bottom: 5px;
            }
            
            .product-id {
                color: #6c757d;
                font-size: 0.9em;
            }
            
            .product-details {
                margin-bottom: 20px;
            }
            
            .detail-row {
                display: flex;
                justify-content: space-between;
                margin-bottom: 8px;
                padding: 5px 0;
            }
            
            .detail-label {
                font-weight: 500;
                color: #495057;
            }
            
            .detail-value {
                color: #6c757d;
                text-align: right;
            }
            
            .price {
                font-size: 1.2em;
                font-weight: 600;
                color: #e74c3c;
            }
            
            .stock {
                font-weight: 500;
            }
            
            .stock.in-stock {
                color: #27ae60;
            }
            
            .stock.low-stock {
                color: #f39c12;
            }
            
            .stock.out-of-stock {
                color: #e74c3c;
            }
            
            .add-to-cart-section {
                border-top: 1px solid #e9ecef;
                padding-top: 15px;
                text-align: center;
            }
            
            .quantity-input {
                width: 80px;
                padding: 8px;
                border: 2px solid #e9ecef;
                border-radius: 5px;
                text-align: center;
                margin-right: 10px;
                font-size: 14px;
            }
            
            .quantity-input:focus {
                outline: none;
                border-color: #667eea;
            }
            
            .add-to-cart-btn {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                cursor: pointer;
                font-weight: 500;
                
            }
            
            .add-to-cart-btn:hover {
                
                
            }
            
            .add-to-cart-btn:disabled {
                background: #6c757d;
                cursor: not-allowed;
                transform: none;
                box-shadow: none;
            }
            
            .empty-message {
                text-align: center;
                padding: 50px;
                color: #6c757d;
                font-size: 1.1em;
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
                <h1>Danh sách Sản phẩm</h1>
            </div>
            
            <div class="navigation">
                <a href="#" onclick="parent.returnToHome()" class="nav-btn">Về Trang Chủ</a>
                <a href="#" onclick="parent.loadContent('./CartURL?service=showCart')" class="nav-btn">Xem Giỏ Hàng</a>
            </div>
            
            <%
                Vector<Products> products = (Vector<Products>) request.getAttribute("products");
                Map<Integer, String> supplierMap = (Map<Integer, String>) request.getAttribute("supplierMap");
                Map<Integer, String> categoryMap = (Map<Integer, String>) request.getAttribute("categoryMap");
                
                if (products != null && !products.isEmpty()) {
            %>
                <div class="products-grid">
                    <% for (Products product : products) { %>
                        <div class="product-card">
                            <div class="product-header">
                                <div class="product-name"><%= product.getProductName() %></div>
                                <div class="product-id">ID: <%= product.getProductID() %></div>
                            </div>
                            
                            <div class="product-details">
                                <div class="detail-row">
                                    <span class="detail-label">Nhà cung cấp:</span>
                                    <span class="detail-value">
                                        <%= supplierMap.get(product.getSupplierID()) != null ? 
                                            supplierMap.get(product.getSupplierID()) : "N/A" %>
                                    </span>
                                </div>
                                
                                <div class="detail-row">
                                    <span class="detail-label">Danh mục:</span>
                                    <span class="detail-value">
                                        <%= categoryMap.get(product.getCategoryID()) != null ? 
                                            categoryMap.get(product.getCategoryID()) : "N/A" %>
                                    </span>
                                </div>
                                
                                <div class="detail-row">
                                    <span class="detail-label">Đơn vị:</span>
                                    <span class="detail-value"><%= product.getQuantityPerUnit() != null ? product.getQuantityPerUnit() : "N/A" %></span>
                                </div>
                                
                                <div class="detail-row">
                                    <span class="detail-label">Giá:</span>
                                    <span class="detail-value price">
                                        $<%= String.format("%.2f", product.getUnitPrice()) %>
                                    </span>
                                </div>
                                
                                <div class="detail-row">
                                    <span class="detail-label">Tồn kho:</span>
                                    <span class="detail-value stock 
                                        <%= product.getUnitsInStock() > 10 ? "in-stock" : 
                                            (product.getUnitsInStock() > 0 ? "low-stock" : "out-of-stock") %>">
                                        <%= product.getUnitsInStock() %> units
                                    </span>
                                </div>
                            </div>
                            
                            <div class="add-to-cart-section">
                                <form action="CartURL?service=addToCart" method="POST" style="display: inline;">
                                    <input type="hidden" name="productId" value="<%= product.getProductID() %>">
                                    <input type="number" name="quantity" value="1" min="1" max="<%= product.getUnitsInStock() %>" 
                                           class="quantity-input" required>
                                    <button type="submit" class="add-to-cart-btn" 
                                            <%= product.getUnitsInStock() <= 0 ? "disabled" : "" %>>
                                        <%= product.getUnitsInStock() > 0 ? "Thêm vào giỏ" : "Hết hàng" %>
                                    </button>
                                </form>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } else { %>
                <div class="empty-message">
                    <h3>Không có sản phẩm nào</h3>
                    <p>Hiện tại không có sản phẩm nào để hiển thị.</p>
                </div>
            <% } %>
            
            <div class="back-link">
                <a href="#" onclick="parent.returnToHome()">← Về Trang Chủ</a>
            </div>
        </div>
    </body>
</html>
