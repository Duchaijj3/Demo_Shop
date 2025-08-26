/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.Shippers;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOShipper;

@WebServlet(name = "ShipperController", urlPatterns = {"/ShipperURL"})
public class ShipperController extends HttpServlet {

    DAOShipper dao = new DAOShipper();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listShippers";
        }
        if (service.equals("listShippers")) {
            String submit = request.getParameter("submit");
            Vector<Shippers> vector;
            if (submit == null) {
                vector = dao.getShippers("Select * from Shippers");
            } else {
                String CompanyName = request.getParameter("CompanyName");
                vector = dao.getShippers("Select * from Shippers where CompanyName like '%" + CompanyName + "%'");
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Shippers");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listShipper.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteShippers")){
            String ShipperID = request.getParameter("ShipperID");
            dao.removeShipper(Integer.parseInt(ShipperID));
            response.sendRedirect("ShipperURL");
        }
        
        if(service.equals("createShipper")){
            String CompanyName = request.getParameter("CompanyName");
            String Phone = request.getParameter("Phone");
            
            dao.addShipper(CompanyName, Phone);
            response.sendRedirect("ShipperURL");
        }
        
        if(service.equals("updateShipper")){
            String ShipperID = request.getParameter("ShipperID");
            String CompanyName = request.getParameter("CompanyName");
            String Phone = request.getParameter("Phone");
            
            dao.updateShipper(Integer.parseInt(ShipperID), CompanyName, Phone);
            response.sendRedirect("ShipperURL");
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
        return "Shipper controller";
    }
}


