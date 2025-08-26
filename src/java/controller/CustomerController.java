/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.Customers;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOCustomer;

@WebServlet(name = "CustomerController", urlPatterns = {"/CustomerURL"})
public class CustomerController extends HttpServlet {

    DAOCustomer dao = new DAOCustomer();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listCustomers";
        }
        if (service.equals("listCustomers")) {
            String submit = request.getParameter("submit");
            Vector<Customers> vector;
            if (submit == null) {
                vector = dao.getCustomers("Select * from Customers");
            } else {
                String CompanyName = request.getParameter("CompanyName");
                vector = dao.getCustomers("Select * from Customers where CompanyName like '%" + CompanyName + "%'");
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Customers");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listCustomer.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteCustomers")){
            String CustomerID = request.getParameter("CustomerID");
            dao.removeCustomer(CustomerID);
            response.sendRedirect("CustomerURL");
        }
        
        if(service.equals("createCustomer")){
            String CustomerID = request.getParameter("CustomerID");
            String CompanyName = request.getParameter("CompanyName");
            String ContactName = request.getParameter("ContactName");
            String ContactTitle = request.getParameter("ContactTitle");
            String Address = request.getParameter("Address");
            String City = request.getParameter("City");
            String Region = request.getParameter("Region");
            String PostalCode = request.getParameter("PostalCode");
            String Country = request.getParameter("Country");
            String Phone = request.getParameter("Phone");
            String Fax = request.getParameter("Fax");
            
            dao.addCustomer(CustomerID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax);
            response.sendRedirect("CustomerURL");
        }
        
        if(service.equals("updateCustomer")){
            String CustomerID = request.getParameter("CustomerID");
            String CompanyName = request.getParameter("CompanyName");
            String ContactName = request.getParameter("ContactName");
            String ContactTitle = request.getParameter("ContactTitle");
            String Address = request.getParameter("Address");
            String City = request.getParameter("City");
            String Region = request.getParameter("Region");
            String PostalCode = request.getParameter("PostalCode");
            String Country = request.getParameter("Country");
            String Phone = request.getParameter("Phone");
            String Fax = request.getParameter("Fax");
            
            dao.updateCustomer(CustomerID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax);
            response.sendRedirect("CustomerURL");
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
        return "Customer controller";
    }
}


