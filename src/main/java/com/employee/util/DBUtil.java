package com.employee.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {

    private static final String URL =
            "jdbc:mysql://localhost:3306/employeedb"
            + "?useSSL=false"
            + "&allowPublicKeyRetrieval=true"
            + "&serverTimezone=UTC";

    private static final String USER = "root";
    private static final String PASSWORD = "Anu@2006"; // change if needed

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("✅ MySQL Driver Loaded");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("❌ MySQL Driver not found", e);
        }
    }

    public static Connection getConnection() {
        try {
            Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("✅ Connected to DB: " + conn.getCatalog());
            return conn;
        } catch (SQLException e) {
            System.err.println("❌ DATABASE CONNECTION FAILED");
            e.printStackTrace();
            throw new RuntimeException("Database connection failed", e);
        }
    }
}
