<%-- 
    Document   : listEmployee
    Following the same format as listProduct.jsp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Employees,java.util.Vector" %>

<%
    Vector<Employees> vector = (Vector<Employees>)request.getAttribute("data");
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
            .create-form input[type="text"], .create-form input[type="number"], .create-form input[type="date"], .create-form select { padding: 8px; width: 150px; margin-right: 10px; margin-bottom: 10px; }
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
            <button class="create-btn" onclick="toggleCreateForm()">Create New Employee</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="EmployeeURL">
                <input type="hidden" name="service" value="createEmployee">
                <h3>Create New Employee</h3>
                <div>
                    <input type="text" name="LastName" placeholder="Last Name" required>
                    <input type="text" name="FirstName" placeholder="First Name" required>
                    <input type="text" name="Title" placeholder="Title">
                    <input type="text" name="TitleOfCourtesy" placeholder="Title Of Courtesy">
                    <input type="date" name="BirthDate" placeholder="Birth Date">
                    <input type="date" name="HireDate" placeholder="Hire Date">
                    <input type="text" name="Address" placeholder="Address">
                    <input type="text" name="City" placeholder="City">
                    <input type="text" name="Region" placeholder="Region">
                    <input type="text" name="PostalCode" placeholder="Postal Code">
                    <input type="text" name="Country" placeholder="Country">
                    <input type="text" name="HomePhone" placeholder="Home Phone">
                    <input type="text" name="Extension" placeholder="Extension">
                    <textarea name="Notes" placeholder="Notes" rows="3" cols="30"></textarea>
                    <select name="ReportsTo">
                        <option value="">Select Manager</option>
                        <option value="1">Employee 1</option>
                        <option value="2">Employee 2</option>
                        <option value="3">Employee 3</option>
                        <!-- Add more employees as needed -->
                    </select>
                    <input type="text" name="PhotoPath" placeholder="Photo Path">
                </div>
                <input type="submit" value="Create Employee">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <form class="search-form" method="GET" action="EmployeeURL">
                <input type="hidden" name="service" value="listEmployees">
                <input type="text" name="LastName" placeholder="Search by Last Name..." value="<%=request.getParameter("LastName") != null ? request.getParameter("LastName") : ""%>">
                <input type="submit" name="submit" value="Search">
                <a href="EmployeeURL?service=listEmployees" style="margin-left: 10px; color: #007bff; text-decoration: none;">Clear Search</a>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>EmployeeID</th>
                        <th>LastName</th>
                        <th>FirstName</th>
                        <th>Title</th>
                        <th>TitleOfCourtesy</th>
                        <th>BirthDate</th>
                        <th>HireDate</th>
                        <th>Address</th>
                        <th>City</th>
                        <th>Region</th>
                        <th>PostalCode</th>
                        <th>Country</th>
                        <th>HomePhone</th>
                        <th>Extension</th>
                        <th>Photo</th>
                        <th>Notes</th>
                        <th>ReportsTo</th>
                        <th>PhotoPath</th>
                        <th>Action</th>
                    </tr>
                    <% for (Employees e : vector) { %>
                    <tr>
                        <td><%=e.getEmployeeID()%></td>
                        <td><%=e.getLastName()%></td>
                        <td><%=e.getFirstName()%></td>
                        <td><%=e.getTitle()%></td>
                        <td><%=e.getTitleOfCourtesy()%></td>
                        <td><%=e.getBirthDate()%></td>
                        <td><%=e.getHireDate()%></td>
                        <td><%=e.getAddress()%></td>
                        <td><%=e.getCity()%></td>
                        <td><%=e.getRegion()%></td>
                        <td><%=e.getPostalCode()%></td>
                        <td><%=e.getCountry()%></td>
                        <td><%=e.getHomePhone()%></td>
                        <td><%=e.getExtension()%></td>
                        <td><%=e.getPhoto()%></td>
                        <td><%=e.getNotes()%></td>
                        <td><%=e.getReportsTo()%></td>
                        <td><%=e.getPhotoPath()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=e.getEmployeeID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this employee?')) window.location.href='EmployeeURL?service=deleteEmployees&EmployeeID=<%=e.getEmployeeID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=e.getEmployeeID()%>" class="hidden">
                        <td colspan="20">
                            <form class="update-form" method="POST" action="EmployeeURL">
                                <input type="hidden" name="service" value="updateEmployee">
                                <input type="hidden" name="EmployeeID" value="<%=e.getEmployeeID()%>">
                                <h4>Update Employee ID: <%=e.getEmployeeID()%></h4>
                                <div>
                                    <label>Employee ID (Read-only):</label>
                                    <input type="number" value="<%=e.getEmployeeID()%>" readonly style="background-color: #f8f9fa;">
                                    <input type="text" name="LastName" value="<%=e.getLastName()%>" placeholder="Last Name" required>
                                    <input type="text" name="FirstName" value="<%=e.getFirstName()%>" placeholder="First Name" required>
                                    <input type="text" name="Title" value="<%=e.getTitle()%>" placeholder="Title">
                                    <input type="text" name="TitleOfCourtesy" value="<%=e.getTitleOfCourtesy()%>" placeholder="Title Of Courtesy">
                                    <input type="date" name="BirthDate" value="<%=e.getBirthDate() != null ? e.getBirthDate().toString() : ""%>" placeholder="Birth Date">
                                    <input type="date" name="HireDate" value="<%=e.getHireDate() != null ? e.getHireDate().toString() : ""%>" placeholder="Hire Date">
                                    <input type="text" name="Address" value="<%=e.getAddress()%>" placeholder="Address">
                                    <input type="text" name="City" value="<%=e.getCity()%>" placeholder="City">
                                    <input type="text" name="Region" value="<%=e.getRegion()%>" placeholder="Region">
                                    <input type="text" name="PostalCode" value="<%=e.getPostalCode()%>" placeholder="Postal Code">
                                    <input type="text" name="Country" value="<%=e.getCountry()%>" placeholder="Country">
                                    <input type="text" name="HomePhone" value="<%=e.getHomePhone()%>" placeholder="Home Phone">
                                    <input type="text" name="Extension" value="<%=e.getExtension()%>" placeholder="Extension">
                                    <textarea name="Notes" placeholder="Notes" rows="3" cols="30"><%=e.getNotes() != null ? e.getNotes() : ""%></textarea>
                                    <select name="ReportsTo">
                                        <option value="1" <%=e.getReportsTo() != null && e.getReportsTo() == 1 ? "selected" : ""%>>Employee 1</option>
                                        <option value="2" <%=e.getReportsTo() != null && e.getReportsTo() == 2 ? "selected" : ""%>>Employee 2</option>
                                        <option value="3" <%=e.getReportsTo() != null && e.getReportsTo() == 3 ? "selected" : ""%>>Employee 3</option>
                                        <!-- Add more employees as needed -->
                                    </select>
                                    <input type="text" name="PhotoPath" value="<%=e.getPhotoPath()%>" placeholder="Photo Path">
                                </div>
                                <input type="submit" value="Update Employee">
                                <button type="button" onclick="toggleUpdateForm('<%=e.getEmployeeID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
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
            
            function toggleUpdateForm(employeeId) {
                const form = document.getElementById('updateForm' + employeeId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>


