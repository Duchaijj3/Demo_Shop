<%-- 
    Document   : listOrder
    Following the same format as listProduct.jsp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Orders,java.util.Vector" %>

<%
    Vector<Orders> vector = (Vector<Orders>)request.getAttribute("data");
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
            .create-form input[type="text"], .create-form input[type="number"], .create-form input[type="date"] { padding: 8px; width: 150px; margin-right: 10px; margin-bottom: 10px; }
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
            <button class="create-btn" onclick="toggleCreateForm()">Create New Order</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="OrderURL">
                <input type="hidden" name="service" value="createOrder">
                <h3>Create New Order</h3>
                <div>
                    <select name="CustomerID" required>
                        <option value="">Select Customer</option>
                        <option value="ALFKI">ALFKI - Alfreds Futterkiste</option>
                        <option value="ANATR">ANATR - Ana Trujillo</option>
                        <option value="ANTON">ANTON - Antonio Moreno</option>
                        <!-- Add more customers as needed -->
                    </select>
                    <select name="EmployeeID">
                        <option value="">Select Employee</option>
                        <option value="1">Employee 1</option>
                        <option value="2">Employee 2</option>
                        <option value="3">Employee 3</option>
                        <!-- Add more employees as needed -->
                    </select>
                    <input type="date" name="OrderDate" placeholder="Order Date">
                    <input type="date" name="RequiredDate" placeholder="Required Date">
                    <input type="date" name="ShippedDate" placeholder="Shipped Date">
                    <select name="ShipVia">
                        <option value="">Select Shipper</option>
                        <option value="1">Shipper 1</option>
                        <option value="2">Shipper 2</option>
                        <option value="3">Shipper 3</option>
                        <!-- Add more shippers as needed -->
                    </select>
                    <input type="number" name="Freight" placeholder="Freight" step="0.01">
                    <input type="text" name="ShipName" placeholder="Ship Name">
                    <input type="text" name="ShipAddress" placeholder="Ship Address">
                    <input type="text" name="ShipCity" placeholder="Ship City">
                    <input type="text" name="ShipRegion" placeholder="Ship Region">
                    <input type="text" name="ShipPostalCode" placeholder="Ship Postal Code">
                    <input type="text" name="ShipCountry" placeholder="Ship Country">
                </div>
                <input type="submit" value="Create Order">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <form class="search-form" method="GET" action="OrderURL">
                <input type="hidden" name="service" value="listOrders">
                <input type="text" name="CustomerID" placeholder="Search by Customer ID..." value="<%=request.getParameter("CustomerID") != null ? request.getParameter("CustomerID") : ""%>">
                <input type="submit" name="submit" value="Search">
                <a href="OrderURL?service=listOrders" style="margin-left: 10px; color: #007bff; text-decoration: none;">Clear Search</a>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>OrderID</th>
                        <th>CustomerID</th>
                        <th>EmployeeID</th>
                        <th>OrderDate</th>
                        <th>RequiredDate</th>
                        <th>ShippedDate</th>
                        <th>ShipVia</th>
                        <th>Freight</th>
                        <th>ShipName</th>
                        <th>ShipAddress</th>
                        <th>ShipCity</th>
                        <th>ShipRegion</th>
                        <th>ShipPostalCode</th>
                        <th>ShipCountry</th>
                        <th>Action</th>
                    </tr>
                    <% for (Orders o : vector) { %>
                    <tr>
                        <td><%=o.getOrderID()%></td>
                        <td><%=o.getCustomerID()%></td>
                        <td><%=o.getEmployeeID()%></td>
                        <td><%=o.getOrderDate()%></td>
                        <td><%=o.getRequiredDate()%></td>
                        <td><%=o.getShippedDate()%></td>
                        <td><%=o.getShipVia()%></td>
                        <td><%=o.getFreight()%></td>
                        <td><%=o.getShipName()%></td>
                        <td><%=o.getShipAddress()%></td>
                        <td><%=o.getShipCity()%></td>
                        <td><%=o.getShipRegion()%></td>
                        <td><%=o.getShipPostalCode()%></td>
                        <td><%=o.getShipCountry()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=o.getOrderID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this order?')) window.location.href='OrderURL?service=deleteOrders&OrderID=<%=o.getOrderID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=o.getOrderID()%>" class="hidden">
                        <td colspan="15">
                            <form class="update-form" method="POST" action="OrderURL">
                                <input type="hidden" name="service" value="updateOrder">
                                <input type="hidden" name="OrderID" value="<%=o.getOrderID()%>">
                                <h4>Update Order ID: <%=o.getOrderID()%></h4>
                                <div>
                                    <label>Order ID (Read-only):</label>
                                    <input type="number" value="<%=o.getOrderID()%>" readonly style="background-color: #f8f9fa;">
                                    <select name="CustomerID" required>
                                        <option value="ALFKI" <%=o.getCustomerID().equals("ALFKI") ? "selected" : ""%>>ALFKI - Alfreds Futterkiste</option>
                                        <option value="ANATR" <%=o.getCustomerID().equals("ANATR") ? "selected" : ""%>>ANATR - Ana Trujillo</option>
                                        <option value="ANTON" <%=o.getCustomerID().equals("ANTON") ? "selected" : ""%>>ANTON - Antonio Moreno</option>
                                        <!-- Add more customers as needed -->
                                    </select>
                                    <select name="EmployeeID">
                                        <option value="1" <%=o.getEmployeeID() != null && o.getEmployeeID() == 1 ? "selected" : ""%>>Employee 1</option>
                                        <option value="2" <%=o.getEmployeeID() != null && o.getEmployeeID() == 2 ? "selected" : ""%>>Employee 2</option>
                                        <option value="3" <%=o.getEmployeeID() != null && o.getEmployeeID() == 3 ? "selected" : ""%>>Employee 3</option>
                                        <!-- Add more employees as needed -->
                                    </select>
                                    <input type="date" name="OrderDate" value="<%=o.getOrderDate() != null ? o.getOrderDate().toString() : ""%>" placeholder="Order Date">
                                    <input type="date" name="RequiredDate" value="<%=o.getRequiredDate() != null ? o.getRequiredDate().toString() : ""%>" placeholder="Required Date">
                                    <input type="date" name="ShippedDate" value="<%=o.getShippedDate() != null ? o.getShippedDate().toString() : ""%>" placeholder="Shipped Date">
                                    <select name="ShipVia">
                                        <option value="1" <%=o.getShipVia() == 1 ? "selected" : ""%>>Shipper 1</option>
                                        <option value="2" <%=o.getShipVia() == 2 ? "selected" : ""%>>Shipper 2</option>
                                        <option value="3" <%=o.getShipVia() == 3 ? "selected" : ""%>>Shipper 3</option>
                                        <!-- Add more shippers as needed -->
                                    </select>
                                    <input type="number" name="Freight" value="<%=o.getFreight()%>" placeholder="Freight" step="0.01">
                                    <input type="text" name="ShipName" value="<%=o.getShipName()%>" placeholder="Ship Name">
                                    <input type="text" name="ShipAddress" value="<%=o.getShipAddress()%>" placeholder="Ship Address">
                                    <input type="text" name="ShipCity" value="<%=o.getShipCity()%>" placeholder="Ship City">
                                    <input type="text" name="ShipRegion" value="<%=o.getShipRegion()%>" placeholder="Ship Region">
                                    <input type="text" name="ShipPostalCode" value="<%=o.getShipPostalCode()%>" placeholder="Ship Postal Code">
                                    <input type="text" name="ShipCountry" value="<%=o.getShipCountry()%>" placeholder="Ship Country">
                                </div>
                                <input type="submit" value="Update Order">
                                <button type="button" onclick="toggleUpdateForm('<%=o.getOrderID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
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
            
            function toggleUpdateForm(orderId) {
                const form = document.getElementById('updateForm' + orderId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>


