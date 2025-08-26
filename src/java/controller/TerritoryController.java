/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.Territories;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOTerritory;

@WebServlet(name = "TerritoryController", urlPatterns = {"/TerritoryURL"})
public class TerritoryController extends HttpServlet {

    DAOTerritory dao = new DAOTerritory();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listTerritories";
        }
        if (service.equals("listTerritories")) {
            String submit = request.getParameter("submit");
            Vector<Territories> vector;
            if (submit == null) {
                vector = dao.getTerritories("Select * from Territories");
            } else {
                String TerritoryDescription = request.getParameter("TerritoryDescription");
                vector = dao.getTerritories("Select * from Territories where TerritoryDescription like '%" + TerritoryDescription + "%'");
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Territories");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listTerritory.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteTerritories")){
            String TerritoryID = request.getParameter("TerritoryID");
            dao.removeTerritory(TerritoryID);
            response.sendRedirect("TerritoryURL");
        }
        
        if(service.equals("createTerritory")){
            String TerritoryID = request.getParameter("TerritoryID");
            String TerritoryDescription = request.getParameter("TerritoryDescription");
            String RegionID = request.getParameter("RegionID");
            
            dao.addTerritory(TerritoryID, TerritoryDescription, Integer.parseInt(RegionID));
            response.sendRedirect("TerritoryURL");
        }
        
        if(service.equals("updateTerritory")){
            String TerritoryID = request.getParameter("TerritoryID");
            String TerritoryDescription = request.getParameter("TerritoryDescription");
            String RegionID = request.getParameter("RegionID");
            
            dao.updateTerritory(TerritoryID, TerritoryDescription, Integer.parseInt(RegionID));
            response.sendRedirect("TerritoryURL");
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
        return "Territory controller";
    }
}


