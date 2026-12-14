package com.connection;

import java.sql.Connection;  
import java.sql.DriverManager;
import com.util.Constant;

public class connection {

    private Connection con; // instance variable to hold connection

    // Static method to get a Connection object
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gym", "root", "");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }

    // Instance method to close the connection
    public void connectionClose() {
        try {
            if (con != null && !con.isClosed()) {
                con.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}