<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Kiểm tra trạng thái đăng nhập
    Boolean isLoggedIn = (Boolean) session.getAttribute("isLoggedIn");
    if (isLoggedIn == null) isLoggedIn = false;
%>

<% if (isLoggedIn) { %>
    <h2>Menu Navigation</h2>
    <ul>
        <li><a href="#" onclick="loadContent('./ProductURL?service=listProducts')">Products</a></li>
        <li><a href="#" onclick="loadContent('./CategoryURL?service=listCategories')">Categories</a></li>
        <li><a href="#" onclick="loadContent('./SupplierURL?service=listSuppliers')">Suppliers</a></li>
        <li><a href="#" onclick="loadContent('./CustomerURL?service=listCustomers')">Customers</a></li>
        <li><a href="#" onclick="loadContent('./ShipperURL?service=listShippers')">Shippers</a></li>
        <li><a href="#" onclick="loadContent('./RegionURL?service=listRegions')">Regions</a></li>
        <li><a href="#" onclick="loadContent('./TerritoryURL?service=listTerritories')">Territories</a></li>
        <li><a href="#" onclick="loadContent('./EmployeeURL?service=listEmployees')">Employees</a></li>
        <li><a href="#" onclick="loadContent('./OrderURL?service=listOrders')">Orders</a></li>
        <li><a href="#" onclick="loadContent('./OrderDetailURL?service=listOrderDetails')">Order Details</a></li>
        <li><a href="#" onclick="loadContent('./EmployeeTerritoryURL?service=listEmployeeTerritories')">Employee Territories</a></li>
        <li><a href="#" onclick="loadContent('./CustomerCustomerDemoURL?service=displayAllCustomerCustomerDemos')">Customer Customer Demo</a></li>
        <li><a href="#" onclick="loadContent('./CustomerDemographicURL?service=displayAllCustomerDemographics')">Customer Demographics</a></li>
    </ul>
<% } else { %>
    <div class="login-required-menu">
        <h2>Login Required</h2>
        <p>Vui lòng đăng nhập để truy cập menu quản lý.</p>
        <a href="login.jsp" class="login-btn-menu">Đăng nhập ngay</a>
    </div>
<% } %>

<script>
    // Test function to check if JavaScript is working
    function testLoadContent() {
        console.log('Test function called!');
        alert('JavaScript is working! Function loadContent should work too.');
        
        var contentArea = document.getElementById('content-area');
        if (contentArea) {
            contentArea.innerHTML = '<div style="text-align: center; padding: 50px; background: #e8f5e8; border-radius: 8px;"><h3>✅ Test Successful!</h3><p>JavaScript function is working correctly.</p><p>Content area found and updated.</p></div>';
        } else {
            alert('Content area not found!');
        }
    }

    // Function to load content into the content area
    function loadContent(url) {
        console.log('Loading content:', url); // Debug log
        
        var contentArea = document.getElementById('content-area');
        if (contentArea) {
            console.log('Content area found, loading:', url); // Debug log
            
            // Show loading message
            contentArea.innerHTML = '<div style="text-align: center; padding: 50px;"><h3>Loading...</h3><p>Đang tải dữ liệu...</p></div>';
            
            // Create iframe to load content
            var iframe = document.createElement('iframe');
            iframe.id = 'content-iframe';
            iframe.src = url;
            iframe.style.width = '100%';
            iframe.style.border = 'none';
            iframe.style.borderRadius = '5px';
            iframe.style.minHeight = '500px';
            
            // Replace loading message with iframe
            setTimeout(function() {
                contentArea.innerHTML = '';
                contentArea.appendChild(iframe);
                setIframeHeight(iframe);
            }, 200);
        } else {
            console.error('Content area not found!'); // Debug log
        }
    }

    // Function to return to home state
    function returnToHome() {
        var contentArea = document.getElementById('content-area');
        if (contentArea) {
            // Reload the page to show Content.jsp
            window.location.reload();
        }
    }

    // Helper: compute available height for the iframe so it fills the content area
    function setIframeHeight(iframe) {
        var contentContainer = document.querySelector('.content');
        if (!contentContainer) return;
        var rect = contentContainer.getBoundingClientRect();
        var available = window.innerHeight - rect.top - 20; // bottom buffer
        if (available < 300) available = 300;
        iframe.style.height = available + 'px';
    }

    // Make functions globally available
    window.loadContent = loadContent;
    window.returnToHome = returnToHome;
    window.testLoadContent = testLoadContent;

    // Set iframe height on window resize
    window.addEventListener('resize', function() {
        var iframe = document.getElementById('content-iframe');
        if (iframe) {
            setIframeHeight(iframe);
        }
    });
</script>

<style>
    .login-required-menu {
        text-align: center;
        padding: 40px 20px;
        color: #666;
    }
    
    .login-required-menu h2 {
        color: #333;
        margin-bottom: 15px;
        font-size: 20px;
    }
    
    .login-required-menu p {
        margin-bottom: 25px;
        line-height: 1.5;
    }
    
    .login-btn-menu {
        display: inline-block;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        text-decoration: none;
        padding: 12px 25px;
        border-radius: 5px;
        font-weight: 500;
        transition: transform 0.2s ease;
    }
    
    .login-btn-menu:hover {
        transform: translateY(-2px);
        text-decoration: none;
        color: white;
    }
</style>
