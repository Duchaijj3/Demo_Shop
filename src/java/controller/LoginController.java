/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import entity.Employees;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import model.DAOEmployee;

@WebServlet(name="LoginController", urlPatterns={"/LoginURL"})
public class LoginController extends HttpServlet {
   
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String service = request.getParameter("service");
        DAOEmployee dao = new DAOEmployee();
        
        if (service == null) {
            service = "login";
        }
        
        switch (service) {
            case "login":
                doLogin(request, response, dao);
                break;
            case "logout":
                doLogout(request, response);
                break;
            default:
                response.sendRedirect("index.jsp");
                break;
        }
    }
    
    private void doLogin(HttpServletRequest request, HttpServletResponse response, DAOEmployee dao) 
            throws ServletException, IOException {
        
        String lastName = request.getParameter("username");
        String firstName = request.getParameter("password");
        
        if (lastName != null && firstName != null && !lastName.trim().isEmpty() && !firstName.trim().isEmpty()) {
            Employees employee = dao.authenticate(lastName.trim(), firstName.trim());
            
            if (employee != null) {
                // Đăng nhập thành công
                HttpSession session = request.getSession();
                session.setAttribute("user", employee);
                session.setAttribute("userName", employee.getFirstName() + " " + employee.getLastName());
                session.setAttribute("isLoggedIn", true);
                
                // Chuyển hướng về trang chủ
                response.sendRedirect("index.jsp");
            } else {
                // Đăng nhập thất bại
                request.setAttribute("error", "Invalid username or password!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } else {
            // Hiển thị form đăng nhập
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
    
    private void doLogout(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect("index.jsp");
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
        return "Login Controller for Employee Authentication";
    }
}
