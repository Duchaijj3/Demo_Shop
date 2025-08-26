/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import entity.Categories;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Vector;
import model.DAOCategory;

@WebServlet(name = "CategoryController", urlPatterns = {"/CategoryURL"})
public class CategoryController extends HttpServlet {

    DAOCategory dao = new DAOCategory();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if (service == null) {
            service = "listCategories";
        }
        if (service.equals("listCategories")) {
            String submit = request.getParameter("submit");
            Vector<Categories> vector;
            if (submit == null) {
                vector = dao.getCategories("Select * from Categories");
            } else {
                String CategoryName = request.getParameter("CategoryName");
                vector = dao.getCategories("Select * from Categories where CategoryName like '%" + CategoryName + "%'");
            }
            request.setAttribute("data", vector);
            request.setAttribute("title", "list of Categories");
            RequestDispatcher dis = request.getRequestDispatcher("/JSP/listCategory.jsp");
            dis.forward(request, response);
        }
        
        if(service.equals("deleteCategories")){
            String CategoryID = request.getParameter("CategoryID");
            dao.removeCategory(Integer.parseInt(CategoryID));
            response.sendRedirect("CategoryURL");
        }
        
        if(service.equals("createCategory")){
            String CategoryName = request.getParameter("CategoryName");
            String Description = request.getParameter("Description");
            dao.addCategory(CategoryName, Description);
            response.sendRedirect("CategoryURL");
        }
        
        if(service.equals("updateCategory")){
            String CategoryID = request.getParameter("CategoryID");
            String CategoryName = request.getParameter("CategoryName");
            String Description = request.getParameter("Description");
            dao.updateCategory(Integer.parseInt(CategoryID), CategoryName, Description);
            response.sendRedirect("CategoryURL");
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
        return "Category controller";
    }
}


