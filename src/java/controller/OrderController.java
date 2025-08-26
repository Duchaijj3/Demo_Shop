/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.Orders;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOOrder;

@WebServlet(name = "OrderController", urlPatterns = {"/OrderURL"})
public class OrderController extends HttpServlet {

    DAOOrder dao = new DAOOrder();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listOrders";
        }
        if (service.equals("listOrders")) {
            String submit = request.getParameter("submit");
            Vector<Orders> vector;
            if (submit == null) {
                vector = dao.getOrders("Select * from Orders");
            } else {
                String CustomerID = request.getParameter("CustomerID");
                vector = dao.getOrders("Select * from Orders where CustomerID like '%" + CustomerID + "%'");
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Orders");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listOrder.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteOrders")){
            String OrderID = request.getParameter("OrderID");
            dao.removeOrder(Integer.parseInt(OrderID));
            response.sendRedirect("OrderURL");
        }
        
        if(service.equals("createOrder")){
            String CustomerID = request.getParameter("CustomerID");
            String EmployeeID = request.getParameter("EmployeeID");
            String OrderDate = request.getParameter("OrderDate");
            String RequiredDate = request.getParameter("RequiredDate");
            String ShippedDate = request.getParameter("ShippedDate");
            String ShipVia = request.getParameter("ShipVia");
            String Freight = request.getParameter("Freight");
            String ShipName = request.getParameter("ShipName");
            String ShipAddress = request.getParameter("ShipAddress");
            String ShipCity = request.getParameter("ShipCity");
            String ShipRegion = request.getParameter("ShipRegion");
            String ShipPostalCode = request.getParameter("ShipPostalCode");
            String ShipCountry = request.getParameter("ShipCountry");
            
            dao.addOrder(CustomerID, Integer.parseInt(EmployeeID), OrderDate, RequiredDate, ShippedDate, Integer.parseInt(ShipVia.isEmpty() ? "0" : ShipVia), Double.parseDouble(Freight.isEmpty() ? "0" : Freight), ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry);
            response.sendRedirect("OrderURL");
        }
        
        if(service.equals("updateOrder")){
            String OrderID = request.getParameter("OrderID");
            String CustomerID = request.getParameter("CustomerID");
            String EmployeeID = request.getParameter("EmployeeID");
            String OrderDate = request.getParameter("OrderDate");
            String RequiredDate = request.getParameter("RequiredDate");
            String ShippedDate = request.getParameter("ShippedDate");
            String ShipVia = request.getParameter("ShipVia");
            String Freight = request.getParameter("Freight");
            String ShipName = request.getParameter("ShipName");
            String ShipAddress = request.getParameter("ShipAddress");
            String ShipCity = request.getParameter("ShipCity");
            String ShipRegion = request.getParameter("ShipRegion");
            String ShipPostalCode = request.getParameter("ShipPostalCode");
            String ShipCountry = request.getParameter("ShipCountry");
            
            dao.updateOrder(Integer.parseInt(OrderID), CustomerID, Integer.parseInt(EmployeeID), OrderDate, RequiredDate, ShippedDate, Integer.parseInt(ShipVia.isEmpty() ? "0" : ShipVia), Double.parseDouble(Freight.isEmpty() ? "0" : Freight), ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry);
            response.sendRedirect("OrderURL");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Order controller";
    }
}


