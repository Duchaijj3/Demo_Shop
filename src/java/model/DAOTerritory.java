/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.Territories;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOTerritory extends DBConnect {

    public int removeTerritory(String id){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from EmployeeTerritories where TerritoryID='" + id + "'");
        String sql = "delete from Territories where TerritoryID='" + id + "'";
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOTerritory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<Territories> getTerritories(String sql){
        Vector<Territories> vector = new Vector<Territories>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                String TerritoryID = rs.getString("TerritoryID");
                String TerritoryDescription = rs.getString("TerritoryDescription");
                int RegionID = rs.getInt("RegionID");
                Territories t = new Territories(TerritoryID, TerritoryDescription, RegionID);
                vector.add(t);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOTerritory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addTerritory(String territoryId, String territoryDescription, int regionId){
        int n = 0;
        String sql = "insert into Territories(TerritoryID, TerritoryDescription, RegionID) values('" + territoryId + "', '" + territoryDescription + "', " + regionId + ")";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOTerritory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateTerritory(String territoryId, String territoryDescription, int regionId){
        int n = 0;
        String sql = "update Territories set TerritoryDescription='" + territoryDescription + "', RegionID=" + regionId + " where TerritoryID='" + territoryId + "'";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOTerritory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}


