/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.EmployeeTerritories;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOEmployeeTerritory;

@WebServlet(name = "EmployeeTerritoryController", urlPatterns = {"/EmployeeTerritoryURL"})
public class EmployeeTerritoryController extends HttpServlet {

    DAOEmployeeTerritory dao = new DAOEmployeeTerritory();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listEmployeeTerritories";
        }
        if (service.equals("listEmployeeTerritories")) {
            String submit = request.getParameter("submit");
            Vector<EmployeeTerritories> vector;
            if (submit == null) {
                vector = dao.getEmployeeTerritories("Select * from EmployeeTerritories");
            } else {
                String EmployeeID = request.getParameter("EmployeeID");
                String TerritoryID = request.getParameter("TerritoryID");
                String sql = "Select * from EmployeeTerritories where 1=1";
                if (EmployeeID != null && !EmployeeID.isEmpty()) {
                    sql += " and EmployeeID like '%" + EmployeeID + "%'";
                }
                if (TerritoryID != null && !TerritoryID.isEmpty()) {
                    sql += " and TerritoryID like '%" + TerritoryID + "%'";
                }
                vector = dao.getEmployeeTerritories(sql);
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Employee Territories");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listEmployeeTerritory.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteEmployeeTerritories")){
            String EmployeeID = request.getParameter("EmployeeID");
            String TerritoryID = request.getParameter("TerritoryID");
            dao.removeEmployeeTerritory(Integer.parseInt(EmployeeID), TerritoryID);
            response.sendRedirect("EmployeeTerritoryURL");
        }
        
        if(service.equals("createEmployeeTerritory")){
            String EmployeeID = request.getParameter("EmployeeID");
            String TerritoryID = request.getParameter("TerritoryID");
            
            dao.addEmployeeTerritory(Integer.parseInt(EmployeeID), TerritoryID);
            response.sendRedirect("EmployeeTerritoryURL");
        }
        
        if(service.equals("updateEmployeeTerritory")){
            // For junction tables, we typically don't update - just redirect back
            response.sendRedirect("EmployeeTerritoryURL");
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
        return "EmployeeTerritory controller";
    }
}


