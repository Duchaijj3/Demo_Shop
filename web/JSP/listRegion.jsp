<%-- 
    Document   : listRegion
    Following the same format as listProduct.jsp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="entity.Regions,java.util.Vector" %>

<%
    Vector<Regions> vector = (Vector<Regions>)request.getAttribute("data");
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
            .create-form input[type="text"] { padding: 8px; width: 200px; margin-right: 10px; margin-bottom: 10px; }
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
            <button class="create-btn" onclick="toggleCreateForm()">Create New Region</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="RegionURL">
                <input type="hidden" name="service" value="createRegion">
                <h3>Create New Region</h3>
                <div>
                    <input type="text" name="RegionDescription" placeholder="Region Description" required>
                </div>
                <input type="submit" value="Create Region">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>
            
            <form class="search-form" method="GET" action="RegionURL">
                <input type="hidden" name="service" value="listRegions">
                <input type="text" name="RegionDescription" placeholder="Search by Region Description..." value="<%=request.getParameter("RegionDescription") != null ? request.getParameter("RegionDescription") : ""%>">
                <input type="submit" name="submit" value="Search">
                <a href="RegionURL?service=listRegions" style="margin-left: 10px; color: #007bff; text-decoration: none;">Clear Search</a>
            </form>
            
            <div class="table-container">
                <table>
                    <tr>
                        <th>RegionID</th>
                        <th>RegionDescription</th>
                        <th>Action</th>
                    </tr>
                    <% for (Regions r : vector) { %>
                    <tr>
                        <td><%=r.getRegionID()%></td>
                        <td><%=r.getRegionDescription()%></td>
                        <td>
                            <button class="update-btn" onclick="toggleUpdateForm('<%=r.getRegionID()%>')">Update</button>
                            <button class="delete-btn" onclick="if(confirm('Are you sure you want to delete this region?')) window.location.href='RegionURL?service=deleteRegions&RegionID=<%=r.getRegionID()%>'">Delete</button>
                        </td>
                    </tr>
                    <tr id="updateForm<%=r.getRegionID()%>" class="hidden">
                        <td colspan="3">
                            <form class="update-form" method="POST" action="RegionURL">
                                <input type="hidden" name="service" value="updateRegion">
                                <input type="hidden" name="RegionID" value="<%=r.getRegionID()%>">
                                <h4>Update Region ID: <%=r.getRegionID()%></h4>
                                <div>
                                    <label>Region ID (Read-only):</label>
                                    <input type="number" value="<%=r.getRegionID()%>" readonly style="background-color: #f8f9fa;">
                                    <input type="text" name="RegionDescription" value="<%=r.getRegionDescription()%>" placeholder="Region Description" required>
                                </div>
                                <input type="submit" value="Update Region">
                                <button type="button" onclick="toggleUpdateForm('<%=r.getRegionID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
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
            
            function toggleUpdateForm(regionId) {
                const form = document.getElementById('updateForm' + regionId);
                form.classList.toggle('hidden');
            }
        </script>
    </body>
</html>


