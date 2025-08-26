<%-- 
    Document   : listCustomerCustomerDemo
    Following the same format as listProduct.jsp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.CustomerCustomerDemo,java.util.Vector" %>

<%
    Vector<CustomerCustomerDemo> vector = (Vector<CustomerCustomerDemo>)request.getAttribute("data");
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
            .create-form input[type="text"] { padding: 8px; width: 150px; margin-right: 10px; margin-bottom: 10px; }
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
            <button class="create-btn" onclick="toggleCreateForm()">Create New Customer Customer Demo</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="CustomerCustomerDemoURL">
                <input type="hidden" name="service" value="createCustomerCustomerDemo">
                <h3>Create New Customer Customer Demo</h3>
                <div>
                    <select name="CustomerID" required>
                        <option value="">Select Customer</option>
                        <option value="ALFKI">ALFKI - Alfreds Futterkiste</option>
                        <option value="ANATR">ANATR - Ana Trujillo</option>
                        <option value="ANTON">ANTON - Antonio Moreno</option>
                        <!-- Add more customers as needed -->
                    </select>
                    <select name="CustomerTypeID" required>
                        <option value="">Select Customer Type</option>
                        <option value="1">Customer Type 1</option>
                        <option value="2">Customer Type 2</option>
                        <option value="3">Customer Type 3</option>
                        <!-- Add more customer types as needed -->
                    </select>
                </div>
                <input type="submit" value="Create Customer Customer Demo">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>CustomerID</th>
                        <th>CustomerTypeID</th>
                        <th>Action</th>
                    </tr>
                    <% for (CustomerCustomerDemo ccd : vector) { %>
                    <tr>
                        <td><%=ccd.getCustomerID()%></td>
                        <td><%=ccd.getCustomerTypeID()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=ccd.getCustomerID()%>', '<%=ccd.getCustomerTypeID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this customer customer demo?')) window.location.href='CustomerCustomerDemoURL?service=deleteCustomerCustomerDemos&CustomerID=<%=ccd.getCustomerID()%>&CustomerTypeID=<%=ccd.getCustomerTypeID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=ccd.getCustomerID()%>_<%=ccd.getCustomerTypeID()%>" class="hidden">
                        <td colspan="3">
                            <form class="update-form" method="POST" action="CustomerCustomerDemoURL">
                                <input type="hidden" name="service" value="updateCustomerCustomerDemo">
                                <input type="hidden" name="CustomerID" value="<%=ccd.getCustomerID()%>">
                                <input type="hidden" name="CustomerTypeID" value="<%=ccd.getCustomerTypeID()%>">
                                <h4>Update Customer Customer Demo: CustomerID=<%=ccd.getCustomerID()%>, CustomerTypeID=<%=ccd.getCustomerTypeID()%></h4>
                                <div>
                                    <label>Customer ID (Read-only):</label>
                                    <input type="text" value="<%=ccd.getCustomerID()%>" readonly style="background-color: #f8f9fa;">
                                    <label>Customer Type ID (Read-only):</label>
                                    <input type="text" value="<%=ccd.getCustomerTypeID()%>" readonly style="background-color: #f8f9fa;">
                                    <p><strong>Note:</strong> To change the relationship, please delete this record and create a new one.</p>
                                </div>
                                <button type="button" onclick="toggleUpdateForm('<%=ccd.getCustomerID()%>', '<%=ccd.getCustomerTypeID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer;">Close</button>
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
            
            function toggleUpdateForm(customerId, customerTypeId) {
                const form = document.getElementById('updateForm' + customerId + '_' + customerTypeId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>


