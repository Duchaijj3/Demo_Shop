/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.Suppliers;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOSupplier extends DBConnect {

    public int removeSupplier(int id){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from Products where SupplierID=" + id);
        String sql = "delete from Suppliers where SupplierID=" + id;
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOSupplier.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<Suppliers> getSuppliers(String sql){
        Vector<Suppliers> vector = new Vector<Suppliers>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                int SupplierID = rs.getInt("SupplierID");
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
                String HomePage = rs.getString("HomePage");
                Suppliers s = new Suppliers(SupplierID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage);
                vector.add(s);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOSupplier.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addSupplier(String companyName, String contactName, String contactTitle, String address, String city, String region, String postalCode, String country, String phone, String fax, String homePage){
        int n = 0;
        String sql = "insert into Suppliers(CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage) " +
                    "values('" + companyName + "', '" + (contactName != null ? contactName : "") + "', '" + (contactTitle != null ? contactTitle : "") + "', " +
                    "'" + (address != null ? address : "") + "', '" + (city != null ? city : "") + "', '" + (region != null ? region : "") + "', " +
                    "'" + (postalCode != null ? postalCode : "") + "', '" + (country != null ? country : "") + "', '" + (phone != null ? phone : "") + "', " +
                    "'" + (fax != null ? fax : "") + "', '" + (homePage != null ? homePage : "") + "')";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOSupplier.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateSupplier(int supplierId, String companyName, String contactName, String contactTitle, String address, String city, String region, String postalCode, String country, String phone, String fax, String homePage){
        int n = 0;
        String sql = "update Suppliers set CompanyName='" + companyName + "', ContactName='" + (contactName != null ? contactName : "") + "', " +
                    "ContactTitle='" + (contactTitle != null ? contactTitle : "") + "', Address='" + (address != null ? address : "") + "', " +
                    "City='" + (city != null ? city : "") + "', Region='" + (region != null ? region : "") + "', " +
                    "PostalCode='" + (postalCode != null ? postalCode : "") + "', Country='" + (country != null ? country : "") + "', " +
                    "Phone='" + (phone != null ? phone : "") + "', Fax='" + (fax != null ? fax : "") + "', " +
                    "HomePage='" + (homePage != null ? homePage : "") + "' where SupplierID=" + supplierId;
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOSupplier.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}


