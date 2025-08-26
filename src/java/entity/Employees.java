/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package entity;

import java.io.Serializable;
import java.sql.Date;

public class Employees implements Serializable {
    private int EmployeeID;
    private String LastName;
    private String FirstName;
    private String Title;
    private String TitleOfCourtesy;
    private Date BirthDate;
    private Date HireDate;
    private String Address;
    private String City;
    private String Region;
    private String PostalCode;
    private String Country;
    private String HomePhone;
    private String Extension;
    private String Photo;
    private String Notes;
    private Integer ReportsTo;
    private String PhotoPath;

    public Employees() {
    }

    public Employees(int EmployeeID, String LastName, String FirstName, String Title, String TitleOfCourtesy, Date BirthDate, Date HireDate, String Address, String City, String Region, String PostalCode, String Country, String HomePhone, String Extension, String Photo, String Notes, Integer ReportsTo, String PhotoPath) {
        this.EmployeeID = EmployeeID;
        this.LastName = LastName;
        this.FirstName = FirstName;
        this.Title = Title;
        this.TitleOfCourtesy = TitleOfCourtesy;
        this.BirthDate = BirthDate;
        this.HireDate = HireDate;
        this.Address = Address;
        this.City = City;
        this.Region = Region;
        this.PostalCode = PostalCode;
        this.Country = Country;
        this.HomePhone = HomePhone;
        this.Extension = Extension;
        this.Photo = Photo;
        this.Notes = Notes;
        this.ReportsTo = ReportsTo;
        this.PhotoPath = PhotoPath;
    }

    public int getEmployeeID() { return EmployeeID; }
    public void setEmployeeID(int EmployeeID) { this.EmployeeID = EmployeeID; }
    public String getLastName() { return LastName; }
    public void setLastName(String LastName) { this.LastName = LastName; }
    public String getFirstName() { return FirstName; }
    public void setFirstName(String FirstName) { this.FirstName = FirstName; }
    public String getTitle() { return Title; }
    public void setTitle(String Title) { this.Title = Title; }
    public String getTitleOfCourtesy() { return TitleOfCourtesy; }
    public void setTitleOfCourtesy(String TitleOfCourtesy) { this.TitleOfCourtesy = TitleOfCourtesy; }
    public Date getBirthDate() { return BirthDate; }
    public void setBirthDate(Date BirthDate) { this.BirthDate = BirthDate; }
    public Date getHireDate() { return HireDate; }
    public void setHireDate(Date HireDate) { this.HireDate = HireDate; }
    public String getAddress() { return Address; }
    public void setAddress(String Address) { this.Address = Address; }
    public String getCity() { return City; }
    public void setCity(String City) { this.City = City; }
    public String getRegion() { return Region; }
    public void setRegion(String Region) { this.Region = Region; }
    public String getPostalCode() { return PostalCode; }
    public void setPostalCode(String PostalCode) { this.PostalCode = PostalCode; }
    public String getCountry() { return Country; }
    public void setCountry(String Country) { this.Country = Country; }
    public String getHomePhone() { return HomePhone; }
    public void setHomePhone(String HomePhone) { this.HomePhone = HomePhone; }
    public String getExtension() { return Extension; }
    public void setExtension(String Extension) { this.Extension = Extension; }
    public String getPhoto() { return Photo; }
    public void setPhoto(String Photo) { this.Photo = Photo; }
    public String getNotes() { return Notes; }
    public void setNotes(String Notes) { this.Notes = Notes; }
    public Integer getReportsTo() { return ReportsTo; }
    public void setReportsTo(Integer ReportsTo) { this.ReportsTo = ReportsTo; }
    public String getPhotoPath() { return PhotoPath; }
    public void setPhotoPath(String PhotoPath) { this.PhotoPath = PhotoPath; }
}


