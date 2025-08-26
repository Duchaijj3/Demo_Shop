/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import entity.Products;
import entity.Suppliers;
import entity.Categories;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Vector;
import model.DAOProduct;
import model.DAOSupplier;
import model.DAOCategory;

@WebServlet(name="ProductDisplayController", urlPatterns={"/ProductDisplayURL"})
public class ProductDisplayController extends HttpServlet {
   
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String service = request.getParameter("service");
        
        if (service == null) {
            service = "displayProducts";
        }
        
        switch (service) {
            case "displayProducts":
                displayProducts(request, response);
                break;
            default:
                response.sendRedirect("index.jsp");
                break;
        }
    }
    
    private void displayProducts(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        DAOProduct productDAO = new DAOProduct();
        DAOSupplier supplierDAO = new DAOSupplier();
        DAOCategory categoryDAO = new DAOCategory();
        
        // Lấy danh sách sản phẩm
        Vector<Products> products = productDAO.getProducts("SELECT * FROM Products ORDER BY ProductName");
        
        // Lấy danh sách suppliers và categories để mapping
        Vector<Suppliers> suppliers = supplierDAO.getSuppliers("SELECT * FROM Suppliers");
        Vector<Categories> categories = categoryDAO.getCategories("SELECT * FROM Categories");
        
        // Tạo maps để tìm supplier name và category name
        java.util.Map<Integer, String> supplierMap = new java.util.HashMap<>();
        java.util.Map<Integer, String> categoryMap = new java.util.HashMap<>();
        
        for (Suppliers supplier : suppliers) {
            supplierMap.put(supplier.getSupplierID(), supplier.getCompanyName());
        }
        
        for (Categories category : categories) {
            categoryMap.put(category.getCategoryID(), category.getCategoryName());
        }
        
        // Set attributes
        request.setAttribute("products", products);
        request.setAttribute("supplierMap", supplierMap);
        request.setAttribute("categoryMap", categoryMap);
        request.setAttribute("title", "Danh sách Sản phẩm");
        
        // Forward to JSP
        request.getRequestDispatcher("/JSP/productDisplay.jsp").forward(request, response);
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
        return "Product Display Controller for Shopping";
    }
}
