/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.OrderDetails;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOOrderDetail;

@WebServlet(name = "OrderDetailController", urlPatterns = {"/OrderDetailURL"})
public class OrderDetailController extends HttpServlet {

    DAOOrderDetail dao = new DAOOrderDetail();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listOrderDetails";
        }
        if (service.equals("listOrderDetails")) {
            String submit = request.getParameter("submit");
            Vector<OrderDetails> vector;
            if (submit == null) {
                vector = dao.getOrderDetails("Select * from [Order Details]");
            } else {
                String OrderID = request.getParameter("OrderID");
                vector = dao.getOrderDetails("Select * from [Order Details] where OrderID like '%" + OrderID + "%'");
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Order Details");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listOrderDetail.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteOrderDetails")){
            String OrderID = request.getParameter("OrderID");
            String ProductID = request.getParameter("ProductID");
            dao.removeOrderDetail(Integer.parseInt(OrderID), Integer.parseInt(ProductID));
            response.sendRedirect("OrderDetailURL");
        }
        
        if(service.equals("createOrderDetail")){
            String OrderID = request.getParameter("OrderID");
            String ProductID = request.getParameter("ProductID");
            String UnitPrice = request.getParameter("UnitPrice");
            String Quantity = request.getParameter("Quantity");
            String Discount = request.getParameter("Discount");
            
            dao.addOrderDetail(Integer.parseInt(OrderID), Integer.parseInt(ProductID), Double.parseDouble(UnitPrice), Integer.parseInt(Quantity), Double.parseDouble(Discount.isEmpty() ? "0" : Discount));
            response.sendRedirect("OrderDetailURL");
        }
        
        if(service.equals("updateOrderDetail")){
            String OrderID = request.getParameter("OrderID");
            String ProductID = request.getParameter("ProductID");
            String UnitPrice = request.getParameter("UnitPrice");
            String Quantity = request.getParameter("Quantity");
            String Discount = request.getParameter("Discount");
            
            dao.updateOrderDetail(Integer.parseInt(OrderID), Integer.parseInt(ProductID), Double.parseDouble(UnitPrice), Integer.parseInt(Quantity), Double.parseDouble(Discount.isEmpty() ? "0" : Discount));
            response.sendRedirect("OrderDetailURL");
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
        return "OrderDetail controller";
    }
}


