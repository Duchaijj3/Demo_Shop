<%-- 
    Document   : listSupplier
    Following the same format as listProduct.jsp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Suppliers,java.util.Vector" %>

<%
    Vector<Suppliers> vector = (Vector<Suppliers>)request.getAttribute("data");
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
            .create-form input[type="text"], .create-form textarea { padding: 8px; width: 200px; margin-right: 10px; margin-bottom: 10px; }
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
            <button class="create-btn" onclick="toggleCreateForm()">Create New Supplier</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="SupplierURL">
                <input type="hidden" name="service" value="createSupplier">
                <h3>Create New Supplier</h3>
                <div>
                    <input type="text" name="CompanyName" placeholder="Company Name" required>
                    <input type="text" name="ContactName" placeholder="Contact Name">
                    <input type="text" name="ContactTitle" placeholder="Contact Title">
                    <input type="text" name="Address" placeholder="Address">
                    <input type="text" name="City" placeholder="City">
                    <input type="text" name="Region" placeholder="Region">
                    <input type="text" name="PostalCode" placeholder="Postal Code">
                    <input type="text" name="Country" placeholder="Country">
                    <input type="text" name="Phone" placeholder="Phone">
                    <input type="text" name="Fax" placeholder="Fax">
                    <textarea name="HomePage" placeholder="Home Page" rows="3" cols="30"></textarea>
                </div>
                <input type="submit" value="Create Supplier">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <form class="search-form" method="GET" action="SupplierURL">
                <input type="hidden" name="service" value="listSuppliers">
                <input type="text" name="CompanyName" placeholder="Search by Company Name..." value="<%=request.getParameter("CompanyName") != null ? request.getParameter("CompanyName") : ""%>">
                <input type="submit" name="submit" value="Search">
                <a href="SupplierURL?service=listSuppliers" style="margin-left: 10px; color: #007bff; text-decoration: none;">Clear Search</a>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>SupplierID</th>
                        <th>CompanyName</th>
                        <th>ContactName</th>
                        <th>ContactTitle</th>
                        <th>Address</th>
                        <th>City</th>
                        <th>Region</th>
                        <th>PostalCode</th>
                        <th>Country</th>
                        <th>Phone</th>
                        <th>Fax</th>
                        <th>HomePage</th>
                        <th>Action</th>
                    </tr>
                    <% for (Suppliers s : vector) { %>
                    <tr>
                        <td><%=s.getSupplierID()%></td>
                        <td><%=s.getCompanyName()%></td>
                        <td><%=s.getContactName()%></td>
                        <td><%=s.getContactTitle()%></td>
                        <td><%=s.getAddress()%></td>
                        <td><%=s.getCity()%></td>
                        <td><%=s.getRegion()%></td>
                        <td><%=s.getPostalCode()%></td>
                        <td><%=s.getCountry()%></td>
                        <td><%=s.getPhone()%></td>
                        <td><%=s.getFax()%></td>
                        <td><%=s.getHomePage()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=s.getSupplierID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this supplier?')) window.location.href='SupplierURL?service=deleteSuppliers&SupplierID=<%=s.getSupplierID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=s.getSupplierID()%>" class="hidden">
                        <td colspan="13">
                            <form class="update-form" method="POST" action="SupplierURL">
                                <input type="hidden" name="service" value="updateSupplier">
                                <input type="hidden" name="SupplierID" value="<%=s.getSupplierID()%>">
                                <h4>Update Supplier ID: <%=s.getSupplierID()%></h4>
                                <div>
                                    <label>Supplier ID (Read-only):</label>
                                    <input type="number" value="<%=s.getSupplierID()%>" readonly style="background-color: #f8f9fa;">
                                    <input type="text" name="CompanyName" value="<%=s.getCompanyName()%>" placeholder="Company Name" required>
                                    <input type="text" name="ContactName" value="<%=s.getContactName()%>" placeholder="Contact Name">
                                    <input type="text" name="ContactTitle" value="<%=s.getContactTitle()%>" placeholder="Contact Title">
                                    <input type="text" name="Address" value="<%=s.getAddress()%>" placeholder="Address">
                                    <input type="text" name="City" value="<%=s.getCity()%>" placeholder="City">
                                    <input type="text" name="Region" value="<%=s.getRegion()%>" placeholder="Region">
                                    <input type="text" name="PostalCode" value="<%=s.getPostalCode()%>" placeholder="Postal Code">
                                    <input type="text" name="Country" value="<%=s.getCountry()%>" placeholder="Country">
                                    <input type="text" name="Phone" value="<%=s.getPhone()%>" placeholder="Phone">
                                    <input type="text" name="Fax" value="<%=s.getFax()%>" placeholder="Fax">
                                    <textarea name="HomePage" placeholder="Home Page" rows="3" cols="30"><%=s.getHomePage() != null ? s.getHomePage() : ""%></textarea>
                                </div>
                                <input type="submit" value="Update Supplier">
                                <button type="button" onclick="toggleUpdateForm('<%=s.getSupplierID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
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
            
            function toggleUpdateForm(supplierId) {
                const form = document.getElementById('updateForm' + supplierId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>


