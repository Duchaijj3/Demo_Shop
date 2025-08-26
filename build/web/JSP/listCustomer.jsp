<%-- 
    Document   : listCustomer
    Following the same format as listProduct.jsp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Customers,java.util.Vector" %>

<%
    Vector<Customers> vector = (Vector<Customers>)request.getAttribute("data");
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
            <button class="create-btn" onclick="toggleCreateForm()">Create New Customer</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="CustomerURL">
                <input type="hidden" name="service" value="createCustomer">
                <h3>Create New Customer</h3>
                <div>
                    <input type="text" name="CustomerID" placeholder="Customer ID (5 characters max)" maxlength="5" required>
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
                </div>
                <input type="submit" value="Create Customer">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <form class="search-form" method="GET" action="CustomerURL">
                <input type="hidden" name="service" value="listCustomers">
                <input type="text" name="CompanyName" placeholder="Search by Company Name..." value="<%=request.getParameter("CompanyName") != null ? request.getParameter("CompanyName") : ""%>">
                <input type="submit" name="submit" value="Search">
                <a href="CustomerURL?service=listCustomers" style="margin-left: 10px; color: #007bff; text-decoration: none;">Clear Search</a>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>CustomerID</th>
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
                        <th>Action</th>
                    </tr>
                    <% for (Customers c : vector) { %>
                    <tr>
                        <td><%=c.getCustomerID()%></td>
                        <td><%=c.getCompanyName()%></td>
                        <td><%=c.getContactName()%></td>
                        <td><%=c.getContactTitle()%></td>
                        <td><%=c.getAddress()%></td>
                        <td><%=c.getCity()%></td>
                        <td><%=c.getRegion()%></td>
                        <td><%=c.getPostalCode()%></td>
                        <td><%=c.getCountry()%></td>
                        <td><%=c.getPhone()%></td>
                        <td><%=c.getFax()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=c.getCustomerID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this customer?')) window.location.href='CustomerURL?service=deleteCustomers&CustomerID=<%=c.getCustomerID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=c.getCustomerID()%>" class="hidden">
                        <td colspan="12">
                            <form class="update-form" method="POST" action="CustomerURL">
                                <input type="hidden" name="service" value="updateCustomer">
                                <input type="hidden" name="CustomerID" value="<%=c.getCustomerID()%>">
                                <h4>Update Customer ID: <%=c.getCustomerID()%></h4>
                                <div>
                                    <label>Customer ID (Read-only):</label>
                                    <input type="text" value="<%=c.getCustomerID()%>" readonly style="background-color: #f8f9fa;">
                                    <input type="text" name="CompanyName" value="<%=c.getCompanyName()%>" placeholder="Company Name" required>
                                    <input type="text" name="ContactName" value="<%=c.getContactName()%>" placeholder="Contact Name">
                                    <input type="text" name="ContactTitle" value="<%=c.getContactTitle()%>" placeholder="Contact Title">
                                    <input type="text" name="Address" value="<%=c.getAddress()%>" placeholder="Address">
                                    <input type="text" name="City" value="<%=c.getCity()%>" placeholder="City">
                                    <input type="text" name="Region" value="<%=c.getRegion()%>" placeholder="Region">
                                    <input type="text" name="PostalCode" value="<%=c.getPostalCode()%>" placeholder="Postal Code">
                                    <input type="text" name="Country" value="<%=c.getCountry()%>" placeholder="Country">
                                    <input type="text" name="Phone" value="<%=c.getPhone()%>" placeholder="Phone">
                                    <input type="text" name="Fax" value="<%=c.getFax()%>" placeholder="Fax">
                                </div>
                                <input type="submit" value="Update Customer">
                                <button type="button" onclick="toggleUpdateForm('<%=c.getCustomerID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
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
            
            function toggleUpdateForm(customerId) {
                const form = document.getElementById('updateForm' + customerId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>


