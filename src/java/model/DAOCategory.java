/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.Categories;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOCategory extends DBConnect {

    public int removeCategory(int id){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from Products where CategoryID=" + id);
        String sql = "delete from Categories where CategoryID=" + id;
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOCategory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<Categories> getCategories(String sql){
        Vector<Categories> vector = new Vector<Categories>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                int CategoryID = rs.getInt("CategoryID");
                String CategoryName = rs.getString("CategoryName");
                String Description = rs.getString("Description");
                Categories c = new Categories(CategoryID, CategoryName, Description);
                vector.add(c);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOCategory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addCategory(String categoryName, String description){
        int n = 0;
        String sql = "insert into Categories(CategoryName, Description) values('" + categoryName + "', '" + (description != null ? description : "") + "')";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOCategory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateCategory(int categoryId, String categoryName, String description){
        int n = 0;
        String sql = "update Categories set CategoryName='" + categoryName + "', Description='" + (description != null ? description : "") + "' where CategoryID=" + categoryId;
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOCategory.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}


