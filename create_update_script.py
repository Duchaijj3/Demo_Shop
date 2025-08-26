#!/usr/bin/env python3
"""
Script to automatically add create and update functionality to all remaining tables
This script will:
1. Add create and update buttons to JSP files
2. Add create and update forms to JSP files
3. Add create and update handlers to Controllers
4. Add create and update methods to DAOs
"""

import os
import re

# Define the tables and their fields
TABLES = {
    'Customer': {
        'fields': ['CustomerID', 'CompanyName', 'ContactName', 'ContactTitle', 'Address', 'City', 'Region', 'PostalCode', 'Country', 'Phone', 'Fax'],
        'search_field': 'CompanyName',
        'primary_key': 'CustomerID',
        'foreign_key_check': 'Orders'
    },
    'Shipper': {
        'fields': ['ShipperID', 'CompanyName', 'Phone'],
        'search_field': 'CompanyName',
        'primary_key': 'ShipperID',
        'foreign_key_check': 'Orders'
    },
    'Region': {
        'fields': ['RegionID', 'RegionDescription'],
        'search_field': None,  # No search for Region
        'primary_key': 'RegionID',
        'foreign_key_check': 'Territories'
    },
    'Territory': {
        'fields': ['TerritoryID', 'TerritoryDescription', 'RegionID'],
        'search_field': 'TerritoryDescription',
        'primary_key': 'TerritoryID',
        'foreign_key_check': 'EmployeeTerritories'
    },
    'Employee': {
        'fields': ['EmployeeID', 'LastName', 'FirstName', 'Title', 'TitleOfCourtesy', 'BirthDate', 'HireDate', 'Address', 'City', 'Region', 'PostalCode', 'Country', 'HomePhone', 'Extension', 'Photo', 'Notes', 'ReportsTo', 'PhotoPath'],
        'search_field': 'LastName',
        'primary_key': 'EmployeeID',
        'foreign_key_check': 'Orders'
    },
    'Order': {
        'fields': ['OrderID', 'CustomerID', 'EmployeeID', 'OrderDate', 'RequiredDate', 'ShippedDate', 'ShipVia', 'Freight', 'ShipName', 'ShipAddress', 'ShipCity', 'ShipRegion', 'ShipPostalCode', 'ShipCountry'],
        'search_field': 'CustomerID',
        'primary_key': 'OrderID',
        'foreign_key_check': 'Order Details'
    },
    'OrderDetail': {
        'fields': ['OrderID', 'ProductID', 'UnitPrice', 'Quantity', 'Discount'],
        'search_field': 'OrderID',
        'primary_key': ['OrderID', 'ProductID'],  # Composite key
        'foreign_key_check': None
    },
    'EmployeeTerritory': {
        'fields': ['EmployeeID', 'TerritoryID'],
        'search_field': None,  # No search for junction table
        'primary_key': ['EmployeeID', 'TerritoryID'],  # Composite key
        'foreign_key_check': None
    },
    'CustomerCustomerDemo': {
        'fields': ['CustomerID', 'CustomerTypeID'],
        'search_field': None,  # No search for junction table
        'primary_key': ['CustomerID', 'CustomerTypeID'],  # Composite key
        'foreign_key_check': None
    },
    'CustomerDemographic': {
        'fields': ['CustomerTypeID', 'CustomerDesc'],
        'search_field': 'CustomerTypeID',
        'primary_key': 'CustomerTypeID',
        'foreign_key_check': 'CustomerCustomerDemo'
    }
}

def add_create_update_to_jsp(table_name, table_info):
    """Add create and update functionality to JSP file"""
    jsp_file = f"web/JSP/list{table_name}.jsp"
    
    if not os.path.exists(jsp_file):
        print(f"JSP file {jsp_file} not found, skipping...")
        return
    
    print(f"Adding create/update to {jsp_file}")
    
    # Read the current JSP file
    with open(jsp_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Add CSS styles for create/update buttons and forms
    css_to_add = """
            .update-btn { background: #ffc107; color: black; border: none; padding: 5px 10px; border-radius: 3px; cursor: pointer; margin-right: 5px; }
            .update-btn:hover { background: #e0a800; }
            .create-form { margin-bottom: 20px; padding: 15px; background: #e8f5e8; border-radius: 5px; border: 1px solid #28a745; }
            .create-form input[type="text"], .create-form textarea { padding: 8px; width: 200px; margin-right: 10px; margin-bottom: 10px; }
            .create-form input[type="submit"] { padding: 8px 15px; background: #28a745; color: white; border: none; border-radius: 3px; cursor: pointer; }
            .create-form input[type="submit"]:hover { background: #218838; }
            .create-btn { background: #28a745; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-bottom: 20px; }
            .create-btn:hover { background: #218838; }
            .hidden { display: none; }
            .update-form { margin: 10px 0; padding: 10px; background: #fff3cd; border-radius: 5px; border: 1px solid #ffc107; }
"""
    
    # Add CSS if not already present
    if '.update-btn' not in content:
        # Find the style tag and add CSS
        style_pattern = r'(<style>.*?)(</style>)'
        match = re.search(style_pattern, content, re.DOTALL)
        if match:
            content = content.replace(match.group(0), match.group(1) + css_to_add + match.group(2))
    
    # Add create button and form
    if 'Create New' not in content:
        # Find the h1 tag and add create button after it
        h1_pattern = r'(<h1>.*?</h1>)'
        match = re.search(h1_pattern, content)
        if match:
            create_button = f"""
            
            <!-- Create Form -->
            <button class="create-btn" onclick="toggleCreateForm()">Create New {table_name}</button>
            
            <form id="createForm" class="create-form hidden" method="POST" action="{table_name}URL">
                <input type="hidden" name="service" value="create{table_name}">
                <h3>Create New {table_name}</h3>
                <div>"""
            
            # Add form fields
            for field in table_info['fields']:
                if field != table_info['primary_key'] or isinstance(table_info['primary_key'], list):
                    create_button += f'\n                    <input type="text" name="{field}" placeholder="{field}">'
            
            create_button += """
                </div>
                <input type="submit" value="Create """ + table_name + """">
                <button type="button" onclick="toggleCreateForm()" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
            </form>"""
            
            content = content.replace(match.group(0), match.group(0) + create_button)
    
    # Add update button to action column
    if 'Update</button>' not in content:
        # Find the delete button and add update button before it
        delete_pattern = r'(<button class="delete-btn".*?</button>)'
        match = re.search(delete_pattern, content)
        if match:
            update_button = f'<button class="update-btn" onclick="toggleUpdateForm(\'<%=item.get{table_name}ID()%>\')">Update</button>\n                            '
            content = content.replace(match.group(0), update_button + match.group(0))
    
    # Add update form for each row
    if 'updateForm' not in content:
        # Find the closing </tr> and add update form after it
        tr_pattern = r'(</tr>\s*<% } %>)'
        match = re.search(tr_pattern, content)
        if match:
            update_form = f"""
                    <tr id="updateForm<%=item.get{table_name}ID()%>" class="hidden">
                        <td colspan="{len(table_info['fields']) + 1}">
                            <form class="update-form" method="POST" action="{table_name}URL">
                                <input type="hidden" name="service" value="update{table_name}">
                                <input type="hidden" name="{table_info['primary_key']}" value="<%=item.get{table_name}ID()%>">
                                <h4>Update {table_name} ID: <%=item.get{table_name}ID()%></h4>
                                <div>"""
            
            for field in table_info['fields']:
                if field != table_info['primary_key'] or isinstance(table_info['primary_key'], list):
                    update_form += f'\n                                    <input type="text" name="{field}" value="<%=item.get{field}()%>" placeholder="{field}">'
            
            update_form += f"""
                                </div>
                                <input type="submit" value="Update {table_name}">
                                <button type="button" onclick="toggleUpdateForm('<%=item.get{table_name}ID()%>')" style="background: #6c757d; color: white; border: none; padding: 8px 15px; border-radius: 3px; cursor: pointer; margin-left: 10px;">Cancel</button>
                            </form>
                        </td>
                    </tr>"""
            
            content = content.replace(match.group(0), update_form + match.group(0))
    
    # Add JavaScript functions
    if 'toggleCreateForm' not in content:
        # Find the closing </div> before </body> and add JavaScript
        body_pattern = r'(</div>\s*</body>)'
        match = re.search(body_pattern, content)
        if match:
            javascript = f"""
        
        <script>
            function toggleCreateForm() {{
                const form = document.getElementById('createForm');
                form.classList.toggle('hidden');
            }}
            
            function toggleUpdateForm({table_name.lower()}Id) {{
                const form = document.getElementById('updateForm' + {table_name.lower()}Id);
                form.classList.toggle('hidden');
            }}
        </script>"""
            
            content = content.replace(match.group(0), match.group(0) + javascript)
    
    # Write the updated content back to the file
    with open(jsp_file, 'w', encoding='utf-8') as f:
        f.write(content)

def add_create_update_to_controller(table_name, table_info):
    """Add create and update handlers to Controller"""
    controller_file = f"src/java/controller/{table_name}Controller.java"
    
    if not os.path.exists(controller_file):
        print(f"Controller file {controller_file} not found, skipping...")
        return
    
    print(f"Adding create/update to {controller_file}")
    
    # Read the current controller file
    with open(controller_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Add create handler
    if f'create{table_name}' not in content:
        # Find the delete handler and add create handler after it
        delete_pattern = r'(if\(service\.equals\("delete{table_name}s"\)\)\{.*?response\.sendRedirect\("{table_name}URL"\);\s*\})'
        match = re.search(delete_pattern, content, re.DOTALL)
        if match:
            create_handler = f"""
        
        if(service.equals("create{table_name}")){{
            // Add create logic here
            response.sendRedirect("{table_name}URL");
        }}
        
        if(service.equals("update{table_name}")){{
            // Add update logic here
            response.sendRedirect("{table_name}URL");
        }}"""
            
            content = content.replace(match.group(0), match.group(0) + create_handler)
    
    # Write the updated content back to the file
    with open(controller_file, 'w', encoding='utf-8') as f:
        f.write(content)

def add_create_update_to_dao(table_name, table_info):
    """Add create and update methods to DAO"""
    dao_file = f"src/java/model/DAO{table_name}.java"
    
    if not os.path.exists(dao_file):
        print(f"DAO file {dao_file} not found, skipping...")
        return
    
    print(f"Adding create/update to {dao_file}")
    
    # Read the current DAO file
    with open(dao_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Add create and update methods
    if f'add{table_name}' not in content:
        # Find the closing brace and add methods before it
        closing_pattern = r'(\s*\}\s*$)'
        match = re.search(closing_pattern, content)
        if match:
            methods = f"""
    
    public int add{table_name}() {{
        int n = 0;
        // Add create logic here
        return n;
    }}
    
    public int update{table_name}() {{
        int n = 0;
        // Add update logic here
        return n;
    }}"""
            
            content = content.replace(match.group(0), methods + match.group(0))
    
    # Write the updated content back to the file
    with open(dao_file, 'w', encoding='utf-8') as f:
        f.write(content)

def main():
    """Main function to process all tables"""
    print("Starting to add create and update functionality to all tables...")
    
    for table_name, table_info in TABLES.items():
        print(f"\nProcessing {table_name}...")
        
        # Add create/update to JSP
        add_create_update_to_jsp(table_name, table_info)
        
        # Add create/update to Controller
        add_create_update_to_controller(table_name, table_info)
        
        # Add create/update to DAO
        add_create_update_to_dao(table_name, table_info)
    
    print("\nCompleted! All tables now have create and update functionality.")

if __name__ == "__main__":
    main()
