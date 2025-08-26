/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import entity.Employees;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Vector;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.sql.Date;

public class DAOEmployee extends DBConnect {

    public int removeEmployee(int id){
        int n = 0;
        //check foreign key
        ResultSet rs = getData("select * from Orders where EmployeeID=" + id);
        String sql = "delete from Employees where EmployeeID=" + id;
        try {
            if(rs.next()){ //exist foreign key
                return n;
            }
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOEmployee.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }

    public Vector<Employees> getEmployees(String sql){
        Vector<Employees> vector = new Vector<Employees>();
        try {
            ResultSet rs = getData(sql);
            while (rs.next()) {
                int EmployeeID = rs.getInt("EmployeeID");
                String LastName = rs.getString("LastName");
                String FirstName = rs.getString("FirstName");
                String Title = rs.getString("Title");
                String TitleOfCourtesy = rs.getString("TitleOfCourtesy");
                Date BirthDate = rs.getDate("BirthDate");
                Date HireDate = rs.getDate("HireDate");
                String Address = rs.getString("Address");
                String City = rs.getString("City");
                String Region = rs.getString("Region");
                String PostalCode = rs.getString("PostalCode");
                String Country = rs.getString("Country");
                String HomePhone = rs.getString("HomePhone");
                String Extension = rs.getString("Extension");
                String Photo = rs.getString("Photo");
                String Notes = rs.getString("Notes");
                Integer ReportsTo = (Integer)rs.getObject("ReportsTo");
                String PhotoPath = rs.getString("PhotoPath");
                Employees e = new Employees(EmployeeID, LastName, FirstName, Title, TitleOfCourtesy, BirthDate, HireDate, Address, City, Region, PostalCode, Country, HomePhone, Extension, Photo, Notes, ReportsTo, PhotoPath);
                vector.add(e);
            }
        } catch (SQLException ex) {
            Logger.getLogger(DAOEmployee.class.getName()).log(Level.SEVERE, null, ex);
        }
        return vector;
    }
    
    public int addEmployee(String lastName, String firstName, String title, String titleOfCourtesy, String birthDate, String hireDate, String address, String city, String region, String postalCode, String country, String homePhone, String extension, String photo, String notes, String reportsTo, String photoPath){
        int n = 0;
        String sql = "insert into Employees(LastName, FirstName, Title, TitleOfCourtesy, BirthDate, HireDate, Address, City, Region, PostalCode, Country, HomePhone, Extension, Photo, Notes, ReportsTo, PhotoPath) " +
                    "values('" + lastName + "', '" + firstName + "', '" + (title != null ? title : "") + "', '" + (titleOfCourtesy != null ? titleOfCourtesy : "") + "', " +
                    (birthDate != null && !birthDate.isEmpty() ? "'" + birthDate + "'" : "NULL") + ", " +
                    (hireDate != null && !hireDate.isEmpty() ? "'" + hireDate + "'" : "NULL") + ", " +
                    "'" + (address != null ? address : "") + "', '" + (city != null ? city : "") + "', '" + (region != null ? region : "") + "', " +
                    "'" + (postalCode != null ? postalCode : "") + "', '" + (country != null ? country : "") + "', '" + (homePhone != null ? homePhone : "") + "', " +
                    "'" + (extension != null ? extension : "") + "', '" + (photo != null ? photo : "") + "', '" + (notes != null ? notes : "") + "', " +
                    (reportsTo != null && !reportsTo.isEmpty() ? reportsTo : "NULL") + ", '" + (photoPath != null ? photoPath : "") + "')";
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOEmployee.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    public int updateEmployee(int employeeId, String lastName, String firstName, String title, String titleOfCourtesy, String birthDate, String hireDate, String address, String city, String region, String postalCode, String country, String homePhone, String extension, String photo, String notes, String reportsTo, String photoPath){
        int n = 0;
        String sql = "update Employees set LastName='" + lastName + "', FirstName='" + firstName + "', Title='" + (title != null ? title : "") + "', " +
                    "TitleOfCourtesy='" + (titleOfCourtesy != null ? titleOfCourtesy : "") + "', " +
                    "BirthDate=" + (birthDate != null && !birthDate.isEmpty() ? "'" + birthDate + "'" : "NULL") + ", " +
                    "HireDate=" + (hireDate != null && !hireDate.isEmpty() ? "'" + hireDate + "'" : "NULL") + ", " +
                    "Address='" + (address != null ? address : "") + "', City='" + (city != null ? city : "") + "', " +
                    "Region='" + (region != null ? region : "") + "', PostalCode='" + (postalCode != null ? postalCode : "") + "', " +
                    "Country='" + (country != null ? country : "") + "', HomePhone='" + (homePhone != null ? homePhone : "") + "', " +
                    "Extension='" + (extension != null ? extension : "") + "', Photo='" + (photo != null ? photo : "") + "', " +
                    "Notes='" + (notes != null ? notes : "") + "', ReportsTo=" + (reportsTo != null && !reportsTo.isEmpty() ? reportsTo : "NULL") + ", " +
                    "PhotoPath='" + (photoPath != null ? photoPath : "") + "' where EmployeeID=" + employeeId;
        try {
            Statement state = conn.createStatement();
            n = state.executeUpdate(sql);
        } catch (SQLException ex) {
            Logger.getLogger(DAOEmployee.class.getName()).log(Level.SEVERE, null, ex);
        }
        return n;
    }
    
    // Method để xác thực đăng nhập
    public Employees authenticate(String lastName, String firstName) {
        String sql = "SELECT * FROM Employees WHERE LastName = '" + lastName + "' AND FirstName = '" + firstName + "'";
        Vector<Employees> employees = getEmployees(sql);
        if (employees.size() > 0) {
            return employees.get(0);
        }
        return null;
    }
}


