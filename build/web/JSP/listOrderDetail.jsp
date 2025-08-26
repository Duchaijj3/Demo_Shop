<%-- 
    Document   : listOrderDetail
    Following the same format as listProduct.jsp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.OrderDetails,java.util.Vector" %>

<%
    Vector<OrderDetails> vector = (Vector<OrderDetails>)request.getAttribute("data");
    String title = (String)request.getAttribute("title");
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title><%=title%></title>
        <style>
            body { font-family: Arial, sans-serif; margin: 20px; }
            .container { max-width: none; margin: 0; padding: 0 20px; }
            .search-form { margin-bottom: 20px; padding: 15px; background: #f5f5f5; border-radius: 5px; }
            .search-form input[type="text"] { padding: 8px; width: 200px; margin-right: 10px; }
            .search-form input[type="submit"] { padding: 8px 15px; background: #007bff; color: white; border: none; border-radius: 3px; cursor: pointer; }
            .search-form input[type="submit"]:hover { background: #0056b3; }
            .table-container { overflow-x: auto; }
            table { width: 100%; border-collapse: collapse; margin-top: 10px; }
            th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
            th { background-color: #f2f2f2; font-weight: bold; }
            tr:nth-child(even) { background-color: #f9f9f9; }
            tr:hover { background-color: #f5f5f5; }
            .delete-btn { background: #dc3545; color: white; border: none; padding: 5px 10px; border-radius: 3px; cursor: pointer; margin-right: 5px; }
            .delete-btn:hover { background: #c82333; }
            .update-btn { background: #ffc107; color: black; border: none; padding: 5px 10px; border-radius: 3px; cursor: pointer; margin-right: 5px; }
            .update-btn:hover { background: #e0a800; }
            .back-link { margin-bottom: 20px; }
            .back-link a { color: #007bff; text-decoration: none; }
            .back-link a:hover { text-decoration: underline; }
            .create-form { margin-bottom: 20px; padding: 15px; background: #e8f5e8; border-radius: 5px; border: 1px solid #28a745; }
            .create-form input[type="text"], .create-form input[type="number"] { padding: 8px; width: 150px; margin-right: 10px; margin-bottom: 10px; }
            .create-form input[type="submit"] { padding: 8px 15px; background: #28a745; color: white; border: none; border-radius: 3px; cursor: pointer; }
            .create-form input[type="submit"]:hover { background: #218838; }
            .create-btn { background: #28a745; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-bottom: 20px; }
            .create-btn:hover { background: #218838; }
            .hidden { display: none; }
            .update-form { margin: 10px 0; padding: 10px; background: #fff3cd; border-radius: 5px; border: 1px solid #ffc107; }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="back-link">
                <a href="javascript:void(0)" onclick="parent.returnToHome()">← Back to Home</a>
            </div>
            
            <h1><%=title%></h1>
            
            <!-- Create Form -->
            <button class="create-btn" onclick="toggleCreateForm()">Create New Order Detail</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="OrderDetailURL">
                <input type="hidden" name="service" value="createOrderDetail">
                <h3>Create New Order Detail</h3>
                <div>
                    <select name="OrderID" required>
                        <option value="">Select Order</option>
                        <option value="10248">Order 10248</option>
                        <option value="10249">Order 10249</option>
                        <option value="10250">Order 10250</option>
                        <!-- Add more orders as needed -->
                    </select>
                    <select name="ProductID" required>
                        <option value="">Select Product</option>
                        <option value="1">Product 1</option>
                        <option value="2">Product 2</option>
                        <option value="3">Product 3</option>
                        <!-- Add more products as needed -->
                    </select>
                    <input type="number" name="UnitPrice" placeholder="Unit Price" step="0.01" required>
                    <input type="number" name="Quantity" placeholder="Quantity" required>
                    <input type="number" name="Discount" placeholder="Discount" step="0.01">
                </div>
                <input type="submit" value="Create Order Detail">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <form class="search-form" method="GET" action="OrderDetailURL">
                <input type="hidden" name="service" value="listOrderDetails">
                <input type="text" name="OrderID" placeholder="Search by Order ID..." value="<%=request.getParameter("OrderID") != null ? request.getParameter("OrderID") : ""%>">
                <input type="submit" name="submit" value="Search">
                <a href="OrderDetailURL?service=listOrderDetails" style="margin-left: 10px; color: #007bff; text-decoration: none;">Clear Search</a>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>OrderID</th>
                        <th>ProductID</th>
                        <th>UnitPrice</th>
                        <th>Quantity</th>
                        <th>Discount</th>
                        <th>Action</th>
                    </tr>
                    <% for (OrderDetails od : vector) { %>
                    <tr>
                        <td><%=od.getOrderID()%></td>
                        <td><%=od.getProductID()%></td>
                        <td><%=od.getUnitPrice()%></td>
                        <td><%=od.getQuantity()%></td>
                        <td><%=od.getDiscount()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=od.getOrderID()%>', '<%=od.getProductID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this order detail?')) window.location.href='OrderDetailURL?service=deleteOrderDetails&OrderID=<%=od.getOrderID()%>&ProductID=<%=od.getProductID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=od.getOrderID()%>_<%=od.getProductID()%>" class="hidden">
                        <td colspan="6">
                            <form class="update-form" method="POST" action="OrderDetailURL">
                                <input type="hidden" name="service" value="updateOrderDetail">
                                <input type="hidden" name="OrderID" value="<%=od.getOrderID()%>">
                                <input type="hidden" name="ProductID" value="<%=od.getProductID()%>">
                                <h4>Update Order Detail: OrderID=<%=od.getOrderID()%>, ProductID=<%=od.getProductID()%></h4>
                                <div>
                                    <label>Order ID (Read-only):</label>
                                    <input type="number" value="<%=od.getOrderID()%>" readonly style="background-color: #f8f9fa;">
                                    <label>Product ID (Read-only):</label>
                                    <input type="number" value="<%=od.getProductID()%>" readonly style="background-color: #f8f9fa;">
                                    <input type="number" name="UnitPrice" value="<%=od.getUnitPrice()%>" placeholder="Unit Price" step="0.01" required>
                                    <input type="number" name="Quantity" value="<%=od.getQuantity()%>" placeholder="Quantity" required>
                                    <input type="number" name="Discount" value="<%=od.getDiscount()%>" placeholder="Discount" step="0.01">
                                </div>
                                <input type="submit" value="Update Order Detail">
                                <button type="button" onclick="toggleUpdateForm('<%=od.getOrderID()%>', '<%=od.getProductID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                </table>
            </div>
        </div>
        
        <script>
            function toggleCreateForm() {
                const form = document.getElementById('createForm');
                form.classList.toggle('hidden');
            }
            
            function toggleUpdateForm(orderId, productId) {
                const form = document.getElementById('updateForm' + orderId + '_' + productId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>


