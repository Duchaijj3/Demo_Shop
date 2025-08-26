/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.OrderDetails;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOOrderDetail extends DBConnect {

    public int removeOrderDetail(int orderId, int productId){
        int n = 0;
        String sql = "delete from [Order Details] where OrderID=" + orderId + " and ProductID=" + productId;
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOOrderDetail.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<OrderDetails> getOrderDetails(String sql){
        Vector<OrderDetails> vector = new Vector<OrderDetails>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                int OrderID = rs.getInt("OrderID");
                int ProductID = rs.getInt("ProductID");
                double UnitPrice = rs.getDouble("UnitPrice");
                int Quantity = rs.getInt("Quantity");
                double Discount = rs.getDouble("Discount");
                OrderDetails od = new OrderDetails(OrderID, ProductID, UnitPrice, Quantity, Discount);
                vector.add(od);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOOrderDetail.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addOrderDetail(int orderId, int productId, double unitPrice, int quantity, double discount){
        int n = 0;
        String sql = "insert into [Order Details](OrderID, ProductID, UnitPrice, Quantity, Discount) values(" + orderId + ", " + productId + ", " + unitPrice + ", " + quantity + ", " + discount + ")";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOOrderDetail.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateOrderDetail(int orderId, int productId, double unitPrice, int quantity, double discount){
        int n = 0;
        String sql = "update [Order Details] set UnitPrice=" + unitPrice + ", Quantity=" + quantity + ", Discount=" + discount + " where OrderID=" + orderId + " and ProductID=" + productId;
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOOrderDetail.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}


