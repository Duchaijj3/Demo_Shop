<%-- 
    Document   : listProduct
    Created on : Aug 20, 2025, 11:33:39 AM
    Author     : ADMIN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Products,java.util.Vector" %>

<%
    Vector<Products> vector = (Vector<Products>)request.getAttribute("data");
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
            .create-form input[type="text"], .create-form input[type="number"], .create-form select { padding: 8px; width: 150px; margin-right: 10px; margin-bottom: 10px; }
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
            <button class="create-btn" onclick="toggleCreateForm()">Create New Product</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="ProductURL">
                <input type="hidden" name="service" value="createProduct">
                <h3>Create New Product</h3>
                <div>
                    <input type="text" name="ProductName" placeholder="Product Name" required>
                    <select name="SupplierID" required>
                        <option value="">Select Supplier</option>
                        <option value="1">Supplier 1</option>
                        <option value="2">Supplier 2</option>
                        <option value="3">Supplier 3</option>
                        <!-- Add more suppliers as needed -->
                    </select>
                    <select name="CategoryID" required>
                        <option value="">Select Category</option>
                        <option value="1">Category 1</option>
                        <option value="2">Category 2</option>
                        <option value="3">Category 3</option>
                        <!-- Add more categories as needed -->
                    </select>
                    <input type="text" name="QuantityPerUnit" placeholder="Quantity Per Unit">
                    <input type="number" name="UnitPrice" placeholder="Unit Price" step="0.01">
                    <input type="number" name="UnitsInStock" placeholder="Units In Stock">
                    <input type="number" name="UnitsOnOrder" placeholder="Units On Order">
                    <input type="number" name="ReorderLevel" placeholder="Reorder Level">
                    <select name="Discontinued">
                        <option value="false">Not Discontinued</option>
                        <option value="true">Discontinued</option>
                    </select>
                </div>
                <input type="submit" value="Create Product">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <form class="search-form" method="GET" action="ProductURL">
                <input type="hidden" name="service" value="listProducts">
                <input type="text" name="ProductName" placeholder="Search by Product Name..." value="<%=request.getParameter("ProductName") != null ? request.getParameter("ProductName") : ""%>">
                <input type="submit" name="submit" value="Search">
                <a href="ProductURL?service=listProducts" style="margin-left: 10px; color: #007bff; text-decoration: none;">Clear Search</a>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>ProductID</th>
                        <th>ProductName</th>
                        <th>SupplierID</th>
                        <th>CategoryID</th>
                        <th>QuantityPerUnit</th>
                        <th>UnitPrice</th>
                        <th>UnitsInStock</th>
                        <th>UnitsOnOrder</th>
                        <th>ReorderLevel</th>
                        <th>Discontinued</th>
                        <th>Action</th>
                    </tr>
                    <%for (Products pro : vector) {%>
                    <tr>
                        <td><%=pro.getProductID()%></td>
                        <td><%=pro.getProductName()%></td>
                        <td><%=pro.getSupplierID()%></td>
                        <td><%=pro.getCategoryID()%></td>
                        <td><%=pro.getQuantityPerUnit()%></td>
                        <td><%=pro.getUnitPrice()%></td>
                        <td><%=pro.getUnitsInStock()%></td>
                        <td><%=pro.getUnitsOnOrder()%></td>
                        <td><%=pro.getReorderLevel()%></td>
                        <td><%=pro.isDiscontinued()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=pro.getProductID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this product?')) window.location.href='ProductURL?service=deleteProducts&ProductID=<%=pro.getProductID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=pro.getProductID()%>" class="hidden">
                        <td colspan="11">
                            <form class="update-form" method="POST" action="ProductURL">
                                <input type="hidden" name="service" value="updateProduct">
                                <input type="hidden" name="ProductID" value="<%=pro.getProductID()%>">
                                <h4>Update Product ID: <%=pro.getProductID()%></h4>
                                <div>
                                    <input type="text" name="ProductName" value="<%=pro.getProductName()%>" placeholder="Product Name" required>
                                    <select name="SupplierID" required>
                                        <option value="1" <%=pro.getSupplierID() == 1 ? "selected" : ""%>>Supplier 1</option>
                                        <option value="2" <%=pro.getSupplierID() == 2 ? "selected" : ""%>>Supplier 2</option>
                                        <option value="3" <%=pro.getSupplierID() == 3 ? "selected" : ""%>>Supplier 3</option>
                                        <!-- Add more suppliers as needed -->
                                    </select>
                                    <select name="CategoryID" required>
                                        <option value="1" <%=pro.getCategoryID() == 1 ? "selected" : ""%>>Category 1</option>
                                        <option value="2" <%=pro.getCategoryID() == 2 ? "selected" : ""%>>Category 2</option>
                                        <option value="3" <%=pro.getCategoryID() == 3 ? "selected" : ""%>>Category 3</option>
                                        <!-- Add more categories as needed -->
                                    </select>
                                    <input type="text" name="QuantityPerUnit" value="<%=pro.getQuantityPerUnit()%>" placeholder="Quantity Per Unit">
                                    <input type="number" name="UnitPrice" value="<%=pro.getUnitPrice()%>" placeholder="Unit Price" step="0.01">
                                    <input type="number" name="UnitsInStock" value="<%=pro.getUnitsInStock()%>" placeholder="Units In Stock">
                                    <input type="number" name="UnitsOnOrder" value="<%=pro.getUnitsOnOrder()%>" placeholder="Units On Order">
                                    <input type="number" name="ReorderLevel" value="<%=pro.getReorderLevel()%>" placeholder="Reorder Level">
                                    <select name="Discontinued">
                                        <option value="false" <%=!pro.isDiscontinued() ? "selected" : ""%>>Not Discontinued</option>
                                        <option value="true" <%=pro.isDiscontinued() ? "selected" : ""%>>Discontinued</option>
                                    </select>
                                </div>
                                <input type="submit" value="Update Product">
                                <button type="button" onclick="toggleUpdateForm('<%=pro.getProductID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
                            </form>
                        </td>
                    </tr>
                    <%}%>
                </table>
            </div>
        </div>
        
        <script>
            function toggleCreateForm() {
                const form = document.getElementById('createForm');
                form.classList.toggle('hidden');
            }
            
            function toggleUpdateForm(productId) {
                const form = document.getElementById('updateForm' + productId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>
