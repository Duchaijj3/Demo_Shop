/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.Suppliers;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOSupplier;

@WebServlet(name = "SupplierController", urlPatterns = {"/SupplierURL"})
public class SupplierController extends HttpServlet {

    DAOSupplier dao = new DAOSupplier();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listSuppliers";
        }
        if (service.equals("listSuppliers")) {
            String submit = request.getParameter("submit");
            Vector<Suppliers> vector;
            if (submit == null) {
                vector = dao.getSuppliers("Select * from Suppliers");
            } else {
                String CompanyName = request.getParameter("CompanyName");
                vector = dao.getSuppliers("Select * from Suppliers where CompanyName like '%" + CompanyName + "%'");
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Suppliers");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listSupplier.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteSuppliers")){
            String SupplierID = request.getParameter("SupplierID");
            dao.removeSupplier(Integer.parseInt(SupplierID));
            response.sendRedirect("SupplierURL");
        }
        
        if(service.equals("createSupplier")){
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
            String HomePage = request.getParameter("HomePage");
            
            dao.addSupplier(CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage);
            response.sendRedirect("SupplierURL");
        }
        
        if(service.equals("updateSupplier")){
            String SupplierID = request.getParameter("SupplierID");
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
            String HomePage = request.getParameter("HomePage");
            
            dao.updateSupplier(Integer.parseInt(SupplierID), CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage);
            response.sendRedirect("SupplierURL");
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
        return "Supplier controller";
    }
}


