/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.Products;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DAOProduct extends DBConnect {

    public int removeProduct(int id){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from [Order Details] where ProductID=" + id);
        String sql = "delete from Products where ProductID=" + id;
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOProduct.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<Products> getProducts(String sql){
        Vector<Products> vector = new Vector<Products>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                int ProductID = rs.getInt("ProductID");
                String ProductName = rs.getString("ProductName");
                int SupplierID = rs.getInt("SupplierID");
                int CategoryID = rs.getInt("CategoryID");
                String QuantityPerUnit = rs.getString("QuantityPerUnit");
                double UnitPrice = rs.getDouble("UnitPrice");
                int UnitsInStock = rs.getInt("UnitsInStock");
                int UnitsOnOrder = rs.getInt("UnitsOnOrder");
                int ReorderLevel = rs.getInt("ReorderLevel");
                boolean Discontinued = rs.getBoolean("Discontinued");
                Products p = new Products(ProductID, ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued);
                vector.add(p);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOProduct.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addProduct(String productName, int supplierId, int categoryId, String quantityPerUnit, double unitPrice, int unitsInStock, int unitsOnOrder, int reorderLevel, boolean discontinued){
        int n = 0;
        String sql = "insert into Products(ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued) " +
                    "values('" + productName + "', " + supplierId + ", " + categoryId + ", '" + (quantityPerUnit != null ? quantityPerUnit : "") + "', " + unitPrice + ", " + unitsInStock + ", " + unitsOnOrder + ", " + reorderLevel + ", " + (discontinued ? 1 : 0) + ")";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOProduct.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateProduct(int productId, String productName, int supplierId, int categoryId, String quantityPerUnit, double unitPrice, int unitsInStock, int unitsOnOrder, int reorderLevel, boolean discontinued){
        int n = 0;
        String sql = "update Products set ProductName='" + productName + "', SupplierID=" + supplierId + ", CategoryID=" + categoryId + 
                    ", QuantityPerUnit='" + (quantityPerUnit != null ? quantityPerUnit : "") + "', UnitPrice=" + unitPrice + 
                    ", UnitsInStock=" + unitsInStock + ", UnitsOnOrder=" + unitsOnOrder + ", ReorderLevel=" + reorderLevel + 
                    ", Discontinued=" + (discontinued ? 1 : 0) + " where ProductID=" + productId;
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOProduct.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
}
