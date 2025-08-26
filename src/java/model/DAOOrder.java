/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.Orders;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.sql.Date;

public class DAOOrder extends DBConnect {

    public int removeOrder(int id){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from [Order Details] where OrderID=" + id);
        String sql = "delete from Orders where OrderID=" + id;
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOOrder.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<Orders> getOrders(String sql){
        Vector<Orders> vector = new Vector<Orders>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                int OrderID = rs.getInt("OrderID");
                String CustomerID = rs.getString("CustomerID");
                Integer EmployeeID = (Integer)rs.getObject("EmployeeID");
                Date OrderDate = rs.getDate("OrderDate");
                Date RequiredDate = rs.getDate("RequiredDate");
                Date ShippedDate = rs.getDate("ShippedDate");
                int ShipVia = rs.getInt("ShipVia");
                double Freight = rs.getDouble("Freight");
                String ShipName = rs.getString("ShipName");
                String ShipAddress = rs.getString("ShipAddress");
                String ShipCity = rs.getString("ShipCity");
                String ShipRegion = rs.getString("ShipRegion");
                String ShipPostalCode = rs.getString("ShipPostalCode");
                String ShipCountry = rs.getString("ShipCountry");
                Orders o = new Orders(OrderID, CustomerID, EmployeeID, OrderDate, RequiredDate, ShippedDate, ShipVia, Freight, ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry);
                vector.add(o);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOOrder.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addOrder(String customerId, int employeeId, String orderDate, String requiredDate, String shippedDate, int shipVia, double freight, String shipName, String shipAddress, String shipCity, String shipRegion, String shipPostalCode, String shipCountry){
        int n = 0;
        String sql = "insert into Orders(CustomerID, EmployeeID, OrderDate, RequiredDate, ShippedDate, ShipVia, Freight, ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry) " +
                    "values('" + customerId + "', " + employeeId + ", " +
                    (orderDate != null && !orderDate.isEmpty() ? "'" + orderDate + "'" : "NULL") + ", " +
                    (requiredDate != null && !requiredDate.isEmpty() ? "'" + requiredDate + "'" : "NULL") + ", " +
                    (shippedDate != null && !shippedDate.isEmpty() ? "'" + shippedDate + "'" : "NULL") + ", " +
                    shipVia + ", " + freight + ", '" + (shipName != null ? shipName : "") + "', " +
                    "'" + (shipAddress != null ? shipAddress : "") + "', '" + (shipCity != null ? shipCity : "") + "', " +
                    "'" + (shipRegion != null ? shipRegion : "") + "', '" + (shipPostalCode != null ? shipPostalCode : "") + "', " +
                    "'" + (shipCountry != null ? shipCountry : "") + "')";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOOrder.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateOrder(int orderId, String customerId, int employeeId, String orderDate, String requiredDate, String shippedDate, int shipVia, double freight, String shipName, String shipAddress, String shipCity, String shipRegion, String shipPostalCode, String shipCountry){
        int n = 0;
        String sql = "update Orders set CustomerID='" + customerId + "', EmployeeID=" + employeeId + ", " +
                    "OrderDate=" + (orderDate != null && !orderDate.isEmpty() ? "'" + orderDate + "'" : "NULL") + ", " +
                    "RequiredDate=" + (requiredDate != null && !requiredDate.isEmpty() ? "'" + requiredDate + "'" : "NULL") + ", " +
                    "ShippedDate=" + (shippedDate != null && !shippedDate.isEmpty() ? "'" + shippedDate + "'" : "NULL") + ", " +
                    "ShipVia=" + shipVia + ", Freight=" + freight + ", ShipName='" + (shipName != null ? shipName : "") + "', " +
                    "ShipAddress='" + (shipAddress != null ? shipAddress : "") + "', ShipCity='" + (shipCity != null ? shipCity : "") + "', " +
                    "ShipRegion='" + (shipRegion != null ? shipRegion : "") + "', ShipPostalCode='" + (shipPostalCode != null ? shipPostalCode : "") + "', " +
                    "ShipCountry='" + (shipCountry != null ? shipCountry : "") + "' where OrderID=" + orderId;
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOOrder.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}


