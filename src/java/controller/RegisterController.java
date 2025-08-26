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
import java.util.Vector;
import model.DAOEmployee;

@WebServlet(name="RegisterController", urlPatterns={"/RegisterURL"})
public class RegisterController extends HttpServlet {
   
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String service = request.getParameter("service");
        
        if (service == null) {
            service = "showRegister";
        }
        
        switch (service) {
            case "showRegister":
                showRegister(request, response);
                break;
            case "register":
                doRegister(request, response);
                break;
            default:
                response.sendRedirect("index.jsp");
                break;
        }
    }
    
    private void showRegister(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
    
    private void doRegister(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        DAOEmployee dao = new DAOEmployee();
        
        // Lấy thông tin từ form
        String lastName = request.getParameter("lastName");
        String firstName = request.getParameter("firstName");
        String title = request.getParameter("title");
        String titleOfCourtesy = request.getParameter("titleOfCourtesy");
        String birthDate = request.getParameter("birthDate");
        String hireDate = request.getParameter("hireDate");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String region = request.getParameter("region");
        String postalCode = request.getParameter("postalCode");
        String country = request.getParameter("country");
        String homePhone = request.getParameter("homePhone");
        String extension = request.getParameter("extension");
        String notes = request.getParameter("notes");
        
        // Kiểm tra dữ liệu bắt buộc
        if (lastName == null || lastName.trim().isEmpty() || 
            firstName == null || firstName.trim().isEmpty()) {
            request.setAttribute("error", "Họ và tên không được để trống!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra xem tài khoản đã tồn tại chưa
        Employees existingEmployee = dao.authenticate(lastName.trim(), firstName.trim());
        if (existingEmployee != null) {
            request.setAttribute("error", "Tài khoản đã tồn tại! Vui lòng chọn họ tên khác.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Thêm nhân viên mới
        int result = dao.addEmployee(
            lastName.trim(), 
            firstName.trim(), 
            title, 
            titleOfCourtesy, 
            birthDate, 
            hireDate, 
            address, 
            city, 
            region, 
            postalCode, 
            country, 
            homePhone, 
            extension, 
            null, // Photo
            notes, 
            null, // ReportsTo
            null  // PhotoPath
        );
        
        if (result > 0) {
            // Đăng ký thành công, tự động đăng nhập
            Employees newEmployee = dao.authenticate(lastName.trim(), firstName.trim());
            if (newEmployee != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", newEmployee);
                session.setAttribute("userName", newEmployee.getFirstName() + " " + newEmployee.getLastName());
                session.setAttribute("isLoggedIn", true);
                
                request.setAttribute("success", "Đăng ký thành công! Chào mừng " + newEmployee.getFirstName() + " " + newEmployee.getLastName());
                response.sendRedirect("index.jsp");
            } else {
                request.setAttribute("error", "Đăng ký thành công nhưng có lỗi khi đăng nhập tự động!");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "Có lỗi xảy ra khi đăng ký! Vui lòng thử lại.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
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
        return "Register Controller for User Registration";
    }
}

