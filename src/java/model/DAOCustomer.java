/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.Customers;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOCustomer extends DBConnect {

    public int removeCustomer(String id){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from Orders where CustomerID='" + id + "'");
        String sql = "delete from Customers where CustomerID='" + id + "'";
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOCustomer.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<Customers> getCustomers(String sql){
        Vector<Customers> vector = new Vector<Customers>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                String CustomerID = rs.getString("CustomerID");
                String CompanyName = rs.getString("CompanyName");
                String ContactName = rs.getString("ContactName");
                String ContactTitle = rs.getString("ContactTitle");
                String Address = rs.getString("Address");
                String City = rs.getString("City");
                String Region = rs.getString("Region");
                String PostalCode = rs.getString("PostalCode");
                String Country = rs.getString("Country");
                String Phone = rs.getString("Phone");
                String Fax = rs.getString("Fax");
                Customers c = new Customers(CustomerID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax);
                vector.add(c);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOCustomer.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addCustomer(String customerId, String companyName, String contactName, String contactTitle, String address, String city, String region, String postalCode, String country, String phone, String fax){
        int n = 0;
        String sql = "insert into Customers(CustomerID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax) " +
                    "values('" + customerId + "', '" + companyName + "', '" + (contactName != null ? contactName : "") + "', " +
                    "'" + (contactTitle != null ? contactTitle : "") + "', '" + (address != null ? address : "") + "', " +
                    "'" + (city != null ? city : "") + "', '" + (region != null ? region : "") + "', " +
                    "'" + (postalCode != null ? postalCode : "") + "', '" + (country != null ? country : "") + "', " +
                    "'" + (phone != null ? phone : "") + "', '" + (fax != null ? fax : "") + "')";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOCustomer.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateCustomer(String customerId, String companyName, String contactName, String contactTitle, String address, String city, String region, String postalCode, String country, String phone, String fax){
        int n = 0;
        String sql = "update Customers set CompanyName='" + companyName + "', ContactName='" + (contactName != null ? contactName : "") + "', " +
                    "ContactTitle='" + (contactTitle != null ? contactTitle : "") + "', Address='" + (address != null ? address : "") + "', " +
                    "City='" + (city != null ? city : "") + "', Region='" + (region != null ? region : "") + "', " +
                    "PostalCode='" + (postalCode != null ? postalCode : "") + "', Country='" + (country != null ? country : "") + "', " +
                    "Phone='" + (phone != null ? phone : "") + "', Fax='" + (fax != null ? fax : "") + "' where CustomerID='" + customerId + "'";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOCustomer.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}


