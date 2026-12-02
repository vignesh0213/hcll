package org.example;

import io.github.bonigarcia.wdm.WebDriverManager;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.edge.EdgeDriver;

import java.io.IOException;
import java.sql.*;

public class Database extends IOException {
    public static void main(String[] args) throws SQLException {
        String host = "localhost";
        String port = "3306";
        Connection con = DriverManager.getConnection("jdbc:mysql://" + host + ":" + port + "/HCL", "root", "Vignesh@123");
        Statement s = con.createStatement();
        ResultSet rs = s.executeQuery("select * from gitcredentials where git_username='vignesh0213'");
        while (rs.next()) {
            WebDriver driver;
            WebDriverManager.edgedriver().setup();
            driver = new EdgeDriver();
            driver.get("https://www.github.com/login");
            driver.findElement(By.id("login_field")).sendKeys(rs.getString("git_username"));
            driver.findElement(By.id("password")).sendKeys(rs.getString("password_encrypted"));
            driver.findElement(By.name("commit")).submit();
            System.out.println(rs.getString("git_username"));
            System.out.println(rs.getString("password_encrypted"));

        }
    }

}