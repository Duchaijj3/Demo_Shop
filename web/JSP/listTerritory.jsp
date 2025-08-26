<%-- 
    Document   : listTerritory
    Following the same format as listProduct.jsp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Territories,java.util.Vector" %>

<%
    Vector<Territories> vector = (Vector<Territories>)request.getAttribute("data");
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
            .create-form input[type="text"], .create-form input[type="number"] { padding: 8px; width: 200px; margin-right: 10px; margin-bottom: 10px; }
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
            <button class="create-btn" onclick="toggleCreateForm()">Create New Territory</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="TerritoryURL">
                <input type="hidden" name="service" value="createTerritory">
                <h3>Create New Territory</h3>
                <div>
                    <input type="text" name="TerritoryID" placeholder="Territory ID" required>
                    <input type="text" name="TerritoryDescription" placeholder="Territory Description" required>
                    <select name="RegionID" required>
                        <option value="">Select Region</option>
                        <option value="1">Region 1</option>
                        <option value="2">Region 2</option>
                        <option value="3">Region 3</option>
                        <option value="4">Region 4</option>
                        <!-- Add more regions as needed -->
                    </select>
                </div>
                <input type="submit" value="Create Territory">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <form class="search-form" method="GET" action="TerritoryURL">
                <input type="hidden" name="service" value="listTerritories">
                <input type="text" name="TerritoryDescription" placeholder="Search by Territory Description..." value="<%=request.getParameter("TerritoryDescription") != null ? request.getParameter("TerritoryDescription") : ""%>">
                <input type="submit" name="submit" value="Search">
                <a href="TerritoryURL?service=listTerritories" style="margin-left: 10px; color: #007bff; text-decoration: none;">Clear Search</a>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>TerritoryID</th>
                        <th>TerritoryDescription</th>
                        <th>RegionID</th>
                        <th>Action</th>
                    </tr>
                    <% for (Territories t : vector) { %>
                    <tr>
                        <td><%=t.getTerritoryID()%></td>
                        <td><%=t.getTerritoryDescription()%></td>
                        <td><%=t.getRegionID()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=t.getTerritoryID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this territory?')) window.location.href='TerritoryURL?service=deleteTerritories&TerritoryID=<%=t.getTerritoryID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=t.getTerritoryID()%>" class="hidden">
                        <td colspan="4">
                            <form class="update-form" method="POST" action="TerritoryURL">
                                <input type="hidden" name="service" value="updateTerritory">
                                <input type="hidden" name="TerritoryID" value="<%=t.getTerritoryID()%>">
                                <h4>Update Territory ID: <%=t.getTerritoryID()%></h4>
                                <div>
                                    <label>Territory ID (Read-only):</label>
                                    <input type="text" value="<%=t.getTerritoryID()%>" readonly style="background-color: #f8f9fa;">
                                    <input type="text" name="TerritoryDescription" value="<%=t.getTerritoryDescription()%>" placeholder="Territory Description" required>
                                    <select name="RegionID" required>
                                        <option value="1" <%=t.getRegionID() == 1 ? "selected" : ""%>>Region 1</option>
                                        <option value="2" <%=t.getRegionID() == 2 ? "selected" : ""%>>Region 2</option>
                                        <option value="3" <%=t.getRegionID() == 3 ? "selected" : ""%>>Region 3</option>
                                        <option value="4" <%=t.getRegionID() == 4 ? "selected" : ""%>>Region 4</option>
                                        <!-- Add more regions as needed -->
                                    </select>
                                </div>
                                <input type="submit" value="Update Territory">
                                <button type="button" onclick="toggleUpdateForm('<%=t.getTerritoryID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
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
            
            function toggleUpdateForm(territoryId) {
                const form = document.getElementById('updateForm' + territoryId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>


