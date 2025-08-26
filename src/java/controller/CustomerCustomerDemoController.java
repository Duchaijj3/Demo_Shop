/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.CustomerCustomerDemo;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOCustomerCustomerDemo;
import java.io.PrintWriter;

@WebServlet(name = "CustomerCustomerDemoController", urlPatterns = {"/CustomerCustomerDemoURL"})
public class CustomerCustomerDemoController extends HttpServlet {

    DAOCustomerCustomerDemo dao = new DAOCustomerCustomerDemo();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try ( PrintWriter out = response.getWriter()) {
            String service = request.getParameter("service");
            if(service == null){
                response.sendRedirect("index.html");
            }
            if(service.equals("displayAllCustomerCustomerDemos")){
                Vector<CustomerCustomerDemo> vector = dao.getCustomerCustomerDemos("Select * from CustomerCustomerDemo");
                request.setAttribute("data", vector);
                request.setAttribute("title", "Customer Customer Demo List");
                request.getRequestDispatcher("JSP/listCustomerCustomerDemo.jsp").forward(request, response);
            }
            if(service.equals("deleteCustomerCustomerDemos")){
                String customerId = request.getParameter("CustomerID");
                String customerTypeId = request.getParameter("CustomerTypeID");
                dao.removeCustomerCustomerDemo(customerId, customerTypeId);
                response.sendRedirect("CustomerCustomerDemoURL?service=displayAllCustomerCustomerDemos");
            }
            if(service.equals("createCustomerCustomerDemo")){
                String customerId = request.getParameter("CustomerID");
                String customerTypeId = request.getParameter("CustomerTypeID");
                dao.addCustomerCustomerDemo(customerId, customerTypeId);
                response.sendRedirect("CustomerCustomerDemoURL?service=displayAllCustomerCustomerDemos");
            }
            if(service.equals("updateCustomerCustomerDemo")){
                // For junction tables, updates are not typical - just redirect
                response.sendRedirect("CustomerCustomerDemoURL?service=displayAllCustomerCustomerDemos");
            }
        } catch(Exception ex){
            response.sendRedirect("index.html");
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
        return "CustomerCustomerDemo controller";
    }
}


