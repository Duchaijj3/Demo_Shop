/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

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
import model.DAOProduct;
import java.util.Vector;

@WebServlet(name="CartController", urlPatterns={"/CartURL"})
public class CartController extends HttpServlet {
   
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String service = request.getParameter("service");
        
        if (service == null) {
            service = "showCart";
        }
        
        switch (service) {
            case "addToCart":
                addToCart(request, response);
                break;
            case "removeFromCart":
                removeFromCart(request, response);
                break;
            case "updateQuantity":
                updateQuantity(request, response);
                break;
            case "showCart":
                showCart(request, response);
                break;
            default:
                response.sendRedirect("index.jsp");
                break;
        }
    }
    
    private void addToCart(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        // Lấy giỏ hàng từ session
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        
        if (cart == null) {
            cart = new HashMap<>();
        }
        
        // Thêm hoặc cập nhật số lượng
        if (cart.containsKey(productId)) {
            cart.put(productId, cart.get(productId) + quantity);
        } else {
            cart.put(productId, quantity);
        }
        
        session.setAttribute("cart", cart);
        
        // Redirect back to product display
        response.sendRedirect("ProductDisplayURL?service=displayProducts");
    }
    
    private void removeFromCart(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        int productId = Integer.parseInt(request.getParameter("productId"));
        
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        
        if (cart != null) {
            cart.remove(productId);
            session.setAttribute("cart", cart);
        }
        
        response.sendRedirect("CartURL?service=showCart");
    }
    
    private void updateQuantity(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        
        if (cart != null && quantity > 0) {
            cart.put(productId, quantity);
            session.setAttribute("cart", cart);
        } else if (cart != null && quantity <= 0) {
            cart.remove(productId);
            session.setAttribute("cart", cart);
        }
        
        response.sendRedirect("CartURL?service=showCart");
    }
    
    private void showCart(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            // Giỏ hàng trống
            request.setAttribute("cartItems", null);
            request.setAttribute("totalAmount", 0.0);
        } else {
            // Lấy thông tin sản phẩm trong giỏ hàng
            DAOProduct productDAO = new DAOProduct();
            Map<Integer, Products> productMap = new HashMap<>();
            
            for (Integer productId : cart.keySet()) {
                Vector<Products> products = productDAO.getProducts("SELECT * FROM Products WHERE ProductID = " + productId);
                if (!products.isEmpty()) {
                    productMap.put(productId, products.get(0));
                }
            }
            
            request.setAttribute("cart", cart);
            request.setAttribute("productMap", productMap);
            
            // Tính tổng tiền
            double totalAmount = 0.0;
            for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                Products product = productMap.get(entry.getKey());
                if (product != null) {
                    totalAmount += product.getUnitPrice() * entry.getValue();
                }
            }
            request.setAttribute("totalAmount", totalAmount);
        }
        
        request.getRequestDispatcher("/JSP/cart.jsp").forward(request, response);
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
        return "Cart Controller for Shopping Cart Management";
    }
}
