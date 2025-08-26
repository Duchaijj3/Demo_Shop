/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.Regions;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAORegion;

@WebServlet(name = "RegionController", urlPatterns = {"/RegionURL"})
public class RegionController extends HttpServlet {

    DAORegion dao = new DAORegion();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listRegions";
        }
        if (service.equals("listRegions")) {
            String submit = request.getParameter("submit");
            Vector<Regions> vector;
            if (submit == null) {
                vector = dao.getRegions("Select * from Region");
            } else {
                String RegionDescription = request.getParameter("RegionDescription");
                vector = dao.getRegions("Select * from Region where RegionDescription like '%" + RegionDescription + "%'");
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Regions");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listRegion.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteRegions")){
            String RegionID = request.getParameter("RegionID");
            dao.removeRegion(Integer.parseInt(RegionID));
            response.sendRedirect("RegionURL");
        }
        
        if(service.equals("createRegion")){
            String RegionDescription = request.getParameter("RegionDescription");
            
            dao.addRegion(RegionDescription);
            response.sendRedirect("RegionURL");
        }
        
        if(service.equals("updateRegion")){
            String RegionID = request.getParameter("RegionID");
            String RegionDescription = request.getParameter("RegionDescription");
            
            dao.updateRegion(Integer.parseInt(RegionID), RegionDescription);
            response.sendRedirect("RegionURL");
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
        return "Region controller";
    }
}


