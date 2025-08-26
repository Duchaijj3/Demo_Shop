/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.CustomerDemographics;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOCustomerDemographic extends DBConnect {

    public int removeCustomerDemographic(String customerTypeId){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from CustomerCustomerDemo where CustomerTypeID='" + customerTypeId + "'");
        String sql = "delete from CustomerDemographics where CustomerTypeID='" + customerTypeId + "'";
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOCustomerDemographic.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<CustomerDemographics> getCustomerDemographics(String sql){
        Vector<CustomerDemographics> vector = new Vector<CustomerDemographics>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                String CustomerTypeID = rs.getString("CustomerTypeID");
                String CustomerDesc = rs.getString("CustomerDesc");
                CustomerDemographics cd = new CustomerDemographics(CustomerTypeID, CustomerDesc);
                vector.add(cd);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOCustomerDemographic.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }

    public void addCustomerDemographic(String customerTypeId, String customerDesc) {
        String sql = "INSERT INTO CustomerDemographics (CustomerTypeID, CustomerDesc) VALUES ('" + customerTypeId + "', " + 
                    (customerDesc != null && !customerDesc.isEmpty() ? "'" + customerDesc + "'" : "NULL") + ")";
        try {
            DBConnect db = new DBConnect();
            db.getData(sql);
        } catch (Exception e) {
            System.out.println("Error adding customer demographic: " + e.getMessage());
        }
    }

    public void updateCustomerDemographic(String customerTypeId, String customerDesc) {
        String sql = "UPDATE CustomerDemographics SET CustomerDesc = " + 
                    (customerDesc != null && !customerDesc.isEmpty() ? "'" + customerDesc + "'" : "NULL") + 
                    " WHERE CustomerTypeID = '" + customerTypeId + "'";
        try {
            DBConnect db = new DBConnect();
            db.getData(sql);
        } catch (Exception e) {
            System.out.println("Error updating customer demographic: " + e.getMessage());
        }
    }
}


