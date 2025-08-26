/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.CustomerDemographics;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOCustomerDemographic;
import java.io.PrintWriter;

@WebServlet(name = "CustomerDemographicController", urlPatterns = {"/CustomerDemographicURL"})
public class CustomerDemographicController extends HttpServlet {

    DAOCustomerDemographic dao = new DAOCustomerDemographic();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try ( PrintWriter out = response.getWriter()) {
            String service = request.getParameter("service");
            if(service == null){
                response.sendRedirect("index.html");
            }
            if(service.equals("displayAllCustomerDemographics")){
                Vector<CustomerDemographics> vector = dao.getCustomerDemographics("Select * from CustomerDemographics");
                request.setAttribute("data", vector);
                request.setAttribute("title", "Customer Demographic List");
                request.getRequestDispatcher("JSP/listCustomerDemographic.jsp").forward(request, response);
            }
            if(service.equals("deleteCustomerDemographics")){
                String customerTypeId = request.getParameter("CustomerTypeID");
                dao.removeCustomerDemographic(customerTypeId);
                response.sendRedirect("CustomerDemographicURL?service=displayAllCustomerDemographics");
            }
            if(service.equals("createCustomerDemographic")){
                String customerTypeId = request.getParameter("CustomerTypeID");
                String customerDesc = request.getParameter("CustomerDesc");
                dao.addCustomerDemographic(customerTypeId, customerDesc);
                response.sendRedirect("CustomerDemographicURL?service=displayAllCustomerDemographics");
            }
            if(service.equals("updateCustomerDemographic")){
                String customerTypeId = request.getParameter("CustomerTypeID");
                String customerDesc = request.getParameter("CustomerDesc");
                dao.updateCustomerDemographic(customerTypeId, customerDesc);
                response.sendRedirect("CustomerDemographicURL?service=displayAllCustomerDemographics");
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
        return "CustomerDemographic controller";
    }
}


