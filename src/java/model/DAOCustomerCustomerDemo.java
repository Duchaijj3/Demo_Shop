/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.CustomerCustomerDemo;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOCustomerCustomerDemo extends DBConnect {

    public int removeCustomerCustomerDemo(String customerId, String customerTypeId){
        int n = 0;
        String sql = "delete from CustomerCustomerDemo where CustomerID='" + customerId + "' and CustomerTypeID='" + customerTypeId + "'";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOCustomerCustomerDemo.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<CustomerCustomerDemo> getCustomerCustomerDemos(String sql){
        Vector<CustomerCustomerDemo> vector = new Vector<CustomerCustomerDemo>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                String CustomerID = rs.getString("CustomerID");
                String CustomerTypeID = rs.getString("CustomerTypeID");
                CustomerCustomerDemo ccd = new CustomerCustomerDemo(CustomerID, CustomerTypeID);
                vector.add(ccd);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOCustomerCustomerDemo.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }

    public void addCustomerCustomerDemo(String customerId, String customerTypeId) {
        String sql = "INSERT INTO CustomerCustomerDemo (CustomerID, CustomerTypeID) VALUES ('" + customerId + "', '" + customerTypeId + "')";
        try {
            DBConnect db = new DBConnect();
            db.getData(sql);
        } catch (Exception e) {
            System.out.println("Error adding customer customer demo: " + e.getMessage());
        }
    }
}


