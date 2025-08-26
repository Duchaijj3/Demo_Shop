/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import entity.Employees;
import entity.Products;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.Vector;
import model.DAOOrder;
import model.DAOOrderDetail;
import model.DAOProduct;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.DBConnect;

@WebServlet(name="CheckoutController", urlPatterns={"/CheckoutURL"})
public class CheckoutController extends HttpServlet {
    
    private DBConnect dbConnect = new DBConnect();
    
    // Kế thừa từ DBConnect để sử dụng getData
    private ResultSet getData(String sql) {
        try {
            Statement state = dbConnect.conn.createStatement();
            return state.executeQuery(sql);
        } catch (SQLException ex) {
            Logger.getLogger(CheckoutController.class.getName()).log(Level.SEVERE, null, ex);
            return null;
        }
    }
   
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String service = request.getParameter("service");
        
        if (service == null) {
            service = "showCheckout";
        }
        
        switch (service) {
            case "showCheckout":
                showCheckout(request, response);
                break;
            case "processCheckout":
                processCheckout(request, response);
                break;
            default:
                response.sendRedirect("index.jsp");
                break;
        }
    }
    
    private void showCheckout(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Kiểm tra đăng nhập
        Boolean isLoggedIn = (Boolean) session.getAttribute("isLoggedIn");
        if (isLoggedIn == null || !isLoggedIn) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Lấy giỏ hàng từ session
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("CartURL?service=showCart");
            return;
        }
        
        // Lấy thông tin sản phẩm trong giỏ hàng
        DAOProduct productDAO = new DAOProduct();
        Map<Integer, Products> productMap = new HashMap<>();
        
        for (Integer productId : cart.keySet()) {
            Vector<Products> products = productDAO.getProducts("SELECT * FROM Products WHERE ProductID = " + productId);
            if (!products.isEmpty()) {
                productMap.put(productId, products.get(0));
            }
        }
        
        // Tính tổng tiền
        double totalAmount = 0.0;
        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
            Products product = productMap.get(entry.getKey());
            if (product != null) {
                totalAmount += product.getUnitPrice() * entry.getValue();
            }
        }
        
        request.setAttribute("cart", cart);
        request.setAttribute("productMap", productMap);
        request.setAttribute("totalAmount", totalAmount);
        
        request.getRequestDispatcher("/JSP/checkout.jsp").forward(request, response);
    }
    
    private void processCheckout(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Kiểm tra đăng nhập
        Boolean isLoggedIn = (Boolean) session.getAttribute("isLoggedIn");
        if (isLoggedIn == null || !isLoggedIn) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Lấy thông tin người dùng
        Employees user = (Employees) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Lấy giỏ hàng từ session
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("CartURL?service=showCart");
            return;
        }
        
        // Lấy thông tin shipping từ form
        String shipName = request.getParameter("shipName");
        String shipAddress = request.getParameter("shipAddress");
        String shipCity = request.getParameter("shipCity");
        String shipRegion = request.getParameter("shipRegion");
        String shipPostalCode = request.getParameter("shipPostalCode");
        String shipCountry = request.getParameter("shipCountry");
        String requiredDate = request.getParameter("requiredDate");
        
        // Validation
        if (shipName == null || shipName.trim().isEmpty() ||
            shipAddress == null || shipAddress.trim().isEmpty() ||
            shipCity == null || shipCity.trim().isEmpty() ||
            shipCountry == null || shipCountry.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng điền đầy đủ thông tin giao hàng!");
            showCheckout(request, response);
            return;
        }
        
        try {
            DAOOrder orderDAO = new DAOOrder();
            DAOOrderDetail orderDetailDAO = new DAOOrderDetail();
            DAOProduct productDAO = new DAOProduct();
            
            // Sử dụng customer có sẵn (ALFKI - Alfreds Futterkiste)
            String customerId = "ALFKI";
            
            // Tạo Order mới
            int orderResult = orderDAO.addOrder(
                customerId, // CustomerID
                user.getEmployeeID(),
                null, // OrderDate (sẽ tự động)
                requiredDate,
                null, // ShippedDate
                1, // ShipVia mặc định
                0.0, // Freight
                shipName.trim(),
                shipAddress.trim(),
                shipCity.trim(),
                shipRegion != null ? shipRegion.trim() : "",
                shipPostalCode != null ? shipPostalCode.trim() : "",
                shipCountry.trim()
            );
            
            if (orderResult > 0) {
                // Lấy OrderID vừa tạo
                int newOrderId = getLastInsertedOrderId();
                
                if (newOrderId > 0) {
                    // Thêm OrderDetails
                    boolean allDetailsAdded = true;
                    
                    for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                        int productId = entry.getKey();
                        int quantity = entry.getValue();
                        
                        // Lấy thông tin sản phẩm
                        Vector<Products> products = productDAO.getProducts("SELECT * FROM Products WHERE ProductID = " + productId);
                        if (!products.isEmpty()) {
                            Products product = products.get(0);
                            
                            // Thêm OrderDetail
                            int detailResult = orderDetailDAO.addOrderDetail(
                                newOrderId,
                                productId,
                                product.getUnitPrice(),
                                quantity,
                                0.0 // Discount mặc định
                            );
                            
                            if (detailResult <= 0) {
                                allDetailsAdded = false;
                                break;
                            }
                        }
                    }
                    
                    if (allDetailsAdded) {
                        // Xóa giỏ hàng
                        session.removeAttribute("cart");
                        
                        // Chuyển đến trang thành công
                        request.setAttribute("orderId", newOrderId);
                        request.setAttribute("success", "Đặt hàng thành công! Mã đơn hàng: " + newOrderId);
                        request.getRequestDispatcher("/JSP/orderSuccess.jsp").forward(request, response);
                        return;
                    } else {
                        // Xóa order đã tạo nếu có lỗi
                        orderDAO.removeOrder(newOrderId);
                        request.setAttribute("error", "Có lỗi xảy ra khi tạo chi tiết đơn hàng!");
                    }
                } else {
                    request.setAttribute("error", "Có lỗi xảy ra khi tạo đơn hàng!");
                }
            } else {
                request.setAttribute("error", "Có lỗi xảy ra khi tạo đơn hàng!");
            }
            
        } catch (Exception e) {
            request.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
        }
        
        // Nếu có lỗi, quay lại trang checkout
        showCheckout(request, response);
    }
    
    private int getLastInsertedOrderId() {
        int orderId = -1;
        try {
            ResultSet rs = getData("SELECT TOP 1 OrderID FROM Orders ORDER BY OrderID DESC");
            if (rs.next()) {
                orderId = rs.getInt("OrderID");
            }
        } catch (SQLException ex) {
            Logger.getLogger(CheckoutController.class.getName()).log(Level.SEVERE, null, ex);
        }
        return orderId;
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
        return "Checkout Controller for Order Processing";
    }
}
