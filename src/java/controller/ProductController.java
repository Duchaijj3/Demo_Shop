/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.Products;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOProduct;

/**
 *
 * @author ADMIN
 */
@WebServlet(name = "ProductController", urlPatterns = {"/ProductURL"})
public class ProductController extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    DAOProduct dao = new DAOProduct();
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
         String service = request.getParameter("service");
            if (service == null) {
                //exception
                // run from servlet
                service = "listProducts";
            }
             if (service.equals("listProducts")) {
                 
                String submit = request.getParameter("submit");
//                call model
                Vector<Products> vector;
                if (submit == null) { //hien thi toan bo
                    // getdata
                    vector = dao.getProducts("Select * from Products");
                } else {
                    String ProductName = request.getParameter("ProductName");
                    vector
                            = dao.getProducts("Select * from Products "
                                    + " where ProductName like '%" + ProductName + "%'");
                }
//                call jsp (select JSP)
//                set data to jsp
                request.setAttribute("data", vector);
               // String title="";
                request.setAttribute("title", "list of Products");
//                select jsp
                 RequestDispatcher dis
                         =request.getRequestDispatcher("/JSP/listProduct.jsp");
//                 run
                dis.forward(request, response);
             }
            
            if(service.equals("deleteProducts")){
                String ProductID=request.getParameter("ProductID");
                int id=Integer.parseInt(ProductID);
                dao.removeProduct(id);
                response.sendRedirect("ProductURL");
            }
        
        if(service.equals("createProduct")){
            String ProductName = request.getParameter("ProductName");
            String SupplierID = request.getParameter("SupplierID");
            String CategoryID = request.getParameter("CategoryID");
            String QuantityPerUnit = request.getParameter("QuantityPerUnit");
            String UnitPrice = request.getParameter("UnitPrice");
            String UnitsInStock = request.getParameter("UnitsInStock");
            String UnitsOnOrder = request.getParameter("UnitsOnOrder");
            String ReorderLevel = request.getParameter("ReorderLevel");
            String Discontinued = request.getParameter("Discontinued");
            
            dao.addProduct(ProductName, 
                          Integer.parseInt(SupplierID), 
                          Integer.parseInt(CategoryID), 
                          QuantityPerUnit, 
                          Double.parseDouble(UnitPrice.isEmpty() ? "0" : UnitPrice), 
                          Integer.parseInt(UnitsInStock.isEmpty() ? "0" : UnitsInStock), 
                          Integer.parseInt(UnitsOnOrder.isEmpty() ? "0" : UnitsOnOrder), 
                          Integer.parseInt(ReorderLevel.isEmpty() ? "0" : ReorderLevel), 
                          Boolean.parseBoolean(Discontinued));
            response.sendRedirect("ProductURL");
        }
        
        if(service.equals("updateProduct")){
            String ProductID = request.getParameter("ProductID");
            String ProductName = request.getParameter("ProductName");
            String SupplierID = request.getParameter("SupplierID");
            String CategoryID = request.getParameter("CategoryID");
            String QuantityPerUnit = request.getParameter("QuantityPerUnit");
            String UnitPrice = request.getParameter("UnitPrice");
            String UnitsInStock = request.getParameter("UnitsInStock");
            String UnitsOnOrder = request.getParameter("UnitsOnOrder");
            String ReorderLevel = request.getParameter("ReorderLevel");
            String Discontinued = request.getParameter("Discontinued");
            
            dao.updateProduct(Integer.parseInt(ProductID),
                            ProductName, 
                            Integer.parseInt(SupplierID), 
                            Integer.parseInt(CategoryID), 
                            QuantityPerUnit, 
                            Double.parseDouble(UnitPrice.isEmpty() ? "0" : UnitPrice), 
                            Integer.parseInt(UnitsInStock.isEmpty() ? "0" : UnitsInStock), 
                            Integer.parseInt(UnitsOnOrder.isEmpty() ? "0" : UnitsOnOrder), 
                            Integer.parseInt(ReorderLevel.isEmpty() ? "0" : ReorderLevel), 
                            Boolean.parseBoolean(Discontinued));
            response.sendRedirect("ProductURL");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Product controller";
    }// </editor-fold>

}
