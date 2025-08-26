/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.EmployeeTerritories;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOEmployeeTerritory extends DBConnect {

    public int removeEmployeeTerritory(int employeeId, String territoryId){
        int n = 0;
        String sql = "delete from EmployeeTerritories where EmployeeID=" + employeeId + " and TerritoryID='" + territoryId + "'";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOEmployeeTerritory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<EmployeeTerritories> getEmployeeTerritories(String sql){
        Vector<EmployeeTerritories> vector = new Vector<EmployeeTerritories>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                int EmployeeID = rs.getInt("EmployeeID");
                String TerritoryID = rs.getString("TerritoryID");
                EmployeeTerritories et = new EmployeeTerritories(EmployeeID, TerritoryID);
                vector.add(et);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOEmployeeTerritory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addEmployeeTerritory(int employeeId, String territoryId){
        int n = 0;
        String sql = "insert into EmployeeTerritories(EmployeeID, TerritoryID) values(" + employeeId + ", '" + territoryId + "')";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOEmployeeTerritory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}


