<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Northwind Database Management</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
            }
            
            .container {
                display: flex;
                flex-direction: column;
                min-height: 100vh;
            }
            
            .banner {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                padding: 20px;
                text-align: center;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }
            
            .banner h1 {
                font-size: 2.5em;
                margin-bottom: 10px;
            }
            
            .banner p {
                font-size: 1.2em;
                opacity: 0.9;
            }
            
            .main-content {
                display: flex;
                flex: 1;
            }
            
            .menu {
                width: 250px;
                background-color: #2c3e50;
                color: white;
                padding: 20px 0;
                box-shadow: 2px 0 5px rgba(0,0,0,0.1);
            }
            
            .menu h2 {
                text-align: center;
                margin-bottom: 20px;
                padding: 0 20px;
                color: #ecf0f1;
                border-bottom: 2px solid #3498db;
                padding-bottom: 10px;
            }
            
            .menu ul {
                list-style: none;
            }
            
            .menu li {
                margin-bottom: 5px;
            }
            
            .menu a {
                display: block;
                padding: 12px 20px;
                color: #ecf0f1;
                text-decoration: none;
                transition: all 0.3s ease;
                border-left: 3px solid transparent;
            }
            
            .menu a:hover {
                background-color: #34495e;
                border-left-color: #3498db;
                transform: translateX(5px);
            }
            
            .content {
                flex: 1;
                padding: 30px;
                background-color: white;
                margin: 20px;
                border-radius: 8px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                overflow: hidden;
            }
            
            .content h2 {
                color: #2c3e50;
                margin-bottom: 20px;
                border-bottom: 2px solid #3498db;
                padding-bottom: 10px;
            }
            
            #content-area {
                width: 100%;
                height: 100%;
                min-height: 500px;
            }
            
            #content-iframe {
                width: 100%;
                height: 100%;
                border: none;
                border-radius: 5px;
                background-color: white;
            }
            
            .welcome-message {
                text-align: center;
                padding: 50px 20px;
            }
            
            .welcome-message h3 {
                color: #2c3e50;
                margin-bottom: 15px;
                font-size: 1.5em;
            }
            
            .welcome-message p {
                color: #7f8c8d;
                line-height: 1.6;
                font-size: 1.1em;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <!-- Banner Section -->
            <div class="banner">
                <jsp:include page="Banner.jsp"/>
            </div>
            
            <div class="main-content">
                <!-- Menu Section -->
                <div class="menu">
                    <jsp:include page="Menu.jsp"/>
                </div>
                
                <!-- Content Section -->
                <div class="content">
                    <div id="content-area">
                        <jsp:include page="Content.jsp"/>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html> 
