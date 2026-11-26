package com.tableanddine.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * Centralized JDBC Database Connection Utility.
 * 
 * =========================================================================
 * HOW TO CONFIGURE YOUR MYSQL CREDENTIALS:
 * 1. Open this file in Eclipse: DBConnection.java
 * 2. Look at the constant PASSWORD below on line 28.
 * 3. Change "root" to your personal MySQL Workbench password (e.g. "admin", "1234", or "").
 * 4. Ensure your MySQL server service is started on localhost:3306.
 * =========================================================================
 */
public class DBConnection {

    // Database connection parameters
    private static final String URL = "jdbc:mysql://localhost:3306/table_and_dine_app";
    private static final String USERNAME = "root";
    
    // >>> CHANGE YOUR MYSQL ROOT PASSWORD HERE <<<
    private static final String PASSWORD = "mysql2301"; 

    static {
        try {
            // Load MySQL 8.x Connector driver class
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("CRITICAL: MySQL JDBC Driver not found in classpath!");
            e.printStackTrace();
        }
    }

    /**
     * Obtains a fresh connection to the table_and_dine MySQL database.
     * @return Connection object
     * @throws SQLException if connection fails
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    /**
     * Safely closes Statement, Connection and ResultSet.
     */
    public static void close(Connection conn, Statement stmt, ResultSet rs) {
        if (rs != null) {
            try { rs.close(); } catch (SQLException ignored) {}
        }
        if (stmt != null) {
            try { stmt.close(); } catch (SQLException ignored) {}
        }
        if (conn != null) {
            try { conn.close(); } catch (SQLException ignored) {}
        }
    }

    public static void close(Connection conn, Statement stmt) {
        close(conn, stmt, null);
    }
}
