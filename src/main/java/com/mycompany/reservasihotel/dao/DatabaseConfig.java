package com.mycompany.reservasihotel.dao;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConfig {
    // URL PostgreSQL (biasanya port 5432)
    private static final String DB_URL = "jdbc:postgresql://localhost:5432/db_reservasi";
    private static final String USER = "postgres"; // Username default postgres
    private static final String PASS = "1"; // Isi password postgres Anda

    public static Connection getConnection() throws SQLException {
        try {
            // Driver untuk PostgreSQL
            Class.forName("org.postgresql.Driver");
            return DriverManager.getConnection(DB_URL, USER, PASS);
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver PostgreSQL tidak ditemukan!");
        }
    }
}