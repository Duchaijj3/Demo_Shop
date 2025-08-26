<%-- 
    Document   : listEmployeeTerritory
    Following the same format as listProduct.jsp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.EmployeeTerritories,java.util.Vector" %>

<%
    Vector<EmployeeTerritories> vector = (Vector<EmployeeTerritories>)request.getAttribute("data");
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
            <button class="create-btn" onclick="toggleCreateForm()">Create New Employee Territory</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="EmployeeTerritoryURL">
                <input type="hidden" name="service" value="createEmployeeTerritory">
                <h3>Create New Employee Territory</h3>
                <div>
                    <select name="EmployeeID" required>
                        <option value="">Select Employee</option>
                        <option value="1">Employee 1</option>
                        <option value="2">Employee 2</option>
                        <option value="3">Employee 3</option>
                        <!-- Add more employees as needed -->
                    </select>
                    <select name="TerritoryID" required>
                        <option value="">Select Territory</option>
                        <option value="01581">01581 - Westboro</option>
                        <option value="01730">01730 - Bedford</option>
                        <option value="01833">01833 - Georgetown</option>
                        <!-- Add more territories as needed -->
                    </select>
                </div>
                <input type="submit" value="Create Employee Territory">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <form class="search-form" method="GET" action="EmployeeTerritoryURL">
                <input type="hidden" name="service" value="listEmployeeTerritories">
                <input type="text" name="EmployeeID" placeholder="Search by Employee ID..." value="<%=request.getParameter("EmployeeID") != null ? request.getParameter("EmployeeID") : ""%>">
                <input type="text" name="TerritoryID" placeholder="Search by Territory ID..." value="<%=request.getParameter("TerritoryID") != null ? request.getParameter("TerritoryID") : ""%>">
                <input type="submit" name="submit" value="Search">
                <a href="EmployeeTerritoryURL?service=listEmployeeTerritories" style="margin-left: 10px; color: #007bff; text-decoration: none;">Clear Search</a>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>EmployeeID</th>
                        <th>TerritoryID</th>
                        <th>Action</th>
                    </tr>
                    <% for (EmployeeTerritories et : vector) { %>
                    <tr>
                        <td><%=et.getEmployeeID()%></td>
                        <td><%=et.getTerritoryID()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=et.getEmployeeID()%>', '<%=et.getTerritoryID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this employee territory?')) window.location.href='EmployeeTerritoryURL?service=deleteEmployeeTerritories&EmployeeID=<%=et.getEmployeeID()%>&TerritoryID=<%=et.getTerritoryID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=et.getEmployeeID()%>_<%=et.getTerritoryID()%>" class="hidden">
                        <td colspan="3">
                            <form class="update-form" method="POST" action="EmployeeTerritoryURL">
                                <input type="hidden" name="service" value="updateEmployeeTerritory">
                                <input type="hidden" name="EmployeeID" value="<%=et.getEmployeeID()%>">
                                <input type="hidden" name="TerritoryID" value="<%=et.getTerritoryID()%>">
                                <h4>Update Employee Territory: EmployeeID=<%=et.getEmployeeID()%>, TerritoryID=<%=et.getTerritoryID()%></h4>
                                <div>
                                    <label>Employee ID (Read-only):</label>
                                    <input type="number" value="<%=et.getEmployeeID()%>" readonly style="background-color: #f8f9fa;">
                                    <label>Territory ID (Read-only):</label>
                                    <input type="text" value="<%=et.getTerritoryID()%>" readonly style="background-color: #f8f9fa;">
                                    <p><strong>Note:</strong> To change the relationship, please delete this record and create a new one.</p>
                                </div>
                                <button type="button" onclick="toggleUpdateForm('<%=et.getEmployeeID()%>', '<%=et.getTerritoryID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer;">Close</button>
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
            
            function toggleUpdateForm(employeeId, territoryId) {
                const form = document.getElementById('updateForm' + employeeId + '_' + territoryId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>


