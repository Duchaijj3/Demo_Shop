/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.Regions;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAORegion extends DBConnect {

    public int removeRegion(int id){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from Territories where RegionID=" + id);
        String sql = "delete from Region where RegionID=" + id;
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAORegion.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<Regions> getRegions(String sql){
        Vector<Regions> vector = new Vector<Regions>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                int RegionID = rs.getInt("RegionID");
                String RegionDescription = rs.getString("RegionDescription");
                Regions r = new Regions(RegionID, RegionDescription);
                vector.add(r);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAORegion.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addRegion(String regionDescription){
        int n = 0;
        String sql = "insert into Region(RegionDescription) values('" + regionDescription + "')";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAORegion.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateRegion(int regionId, String regionDescription){
        int n = 0;
        String sql = "update Region set RegionDescription='" + regionDescription + "' where RegionID=" + regionId;
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAORegion.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}


