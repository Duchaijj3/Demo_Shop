/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.Shippers;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOShipper extends DBConnect {

    public int removeShipper(int id){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from Orders where ShipVia=" + id);
        String sql = "delete from Shippers where ShipperID=" + id;
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOShipper.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<Shippers> getShippers(String sql){
        Vector<Shippers> vector = new Vector<Shippers>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                int ShipperID = rs.getInt("ShipperID");
                String CompanyName = rs.getString("CompanyName");
                String Phone = rs.getString("Phone");
                Shippers s = new Shippers(ShipperID, CompanyName, Phone);
                vector.add(s);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOShipper.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addShipper(String companyName, String phone){
        int n = 0;
        String sql = "insert into Shippers(CompanyName, Phone) values('" + companyName + "', '" + (phone != null ? phone : "") + "')";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOShipper.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateShipper(int shipperId, String companyName, String phone){
        int n = 0;
        String sql = "update Shippers set CompanyName='" + companyName + "', Phone='" + (phone != null ? phone : "") + "' where ShipperID=" + shipperId;
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOShipper.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}


