/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.Employees;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOEmployee;

@WebServlet(name = "EmployeeController", urlPatterns = {"/EmployeeURL"})
public class EmployeeController extends HttpServlet {

    DAOEmployee dao = new DAOEmployee();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listEmployees";
        }
        if (service.equals("listEmployees")) {
            String submit = request.getParameter("submit");
            Vector<Employees> vector;
            if (submit == null) {
                vector = dao.getEmployees("Select * from Employees");
            } else {
                String LastName = request.getParameter("LastName");
                vector = dao.getEmployees("Select * from Employees where LastName like '%" + LastName + "%'");
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Employees");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listEmployee.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteEmployees")){
            String EmployeeID = request.getParameter("EmployeeID");
            dao.removeEmployee(Integer.parseInt(EmployeeID));
            response.sendRedirect("EmployeeURL");
        }
        
        if(service.equals("createEmployee")){
            String LastName = request.getParameter("LastName");
            String FirstName = request.getParameter("FirstName");
            String Title = request.getParameter("Title");
            String TitleOfCourtesy = request.getParameter("TitleOfCourtesy");
            String BirthDate = request.getParameter("BirthDate");
            String HireDate = request.getParameter("HireDate");
            String Address = request.getParameter("Address");
            String City = request.getParameter("City");
            String Region = request.getParameter("Region");
            String PostalCode = request.getParameter("PostalCode");
            String Country = request.getParameter("Country");
            String HomePhone = request.getParameter("HomePhone");
            String Extension = request.getParameter("Extension");
            String Photo = request.getParameter("Photo");
            String Notes = request.getParameter("Notes");
            String ReportsTo = request.getParameter("ReportsTo");
            String PhotoPath = request.getParameter("PhotoPath");
            
            dao.addEmployee(LastName, FirstName, Title, TitleOfCourtesy, BirthDate, HireDate, Address, City, Region, PostalCode, Country, HomePhone, Extension, Photo, Notes, ReportsTo, PhotoPath);
            response.sendRedirect("EmployeeURL");
        }
        
        if(service.equals("updateEmployee")){
            String EmployeeID = request.getParameter("EmployeeID");
            String LastName = request.getParameter("LastName");
            String FirstName = request.getParameter("FirstName");
            String Title = request.getParameter("Title");
            String TitleOfCourtesy = request.getParameter("TitleOfCourtesy");
            String BirthDate = request.getParameter("BirthDate");
            String HireDate = request.getParameter("HireDate");
            String Address = request.getParameter("Address");
            String City = request.getParameter("City");
            String Region = request.getParameter("Region");
            String PostalCode = request.getParameter("PostalCode");
            String Country = request.getParameter("Country");
            String HomePhone = request.getParameter("HomePhone");
            String Extension = request.getParameter("Extension");
            String Photo = request.getParameter("Photo");
            String Notes = request.getParameter("Notes");
            String ReportsTo = request.getParameter("ReportsTo");
            String PhotoPath = request.getParameter("PhotoPath");
            
            dao.updateEmployee(Integer.parseInt(EmployeeID), LastName, FirstName, Title, TitleOfCourtesy, BirthDate, HireDate, Address, City, Region, PostalCode, Country, HomePhone, Extension, Photo, Notes, ReportsTo, PhotoPath);
            response.sendRedirect("EmployeeURL");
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
        return "Employee controller";
    }
}


