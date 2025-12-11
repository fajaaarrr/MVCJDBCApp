/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;

/**
 *
 * @author FAJAR
 */
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private final String driver = "org.sqlite.JDBC";
    private final String url;

    public DBConnection(String absoluteDbPath) {
        // Menggabungkan protokol jdbc:sqlite: dengan lokasi file absolute
        this.url = "jdbc:sqlite:" + absoluteDbPath;
    }

    public Connection connect() throws SQLException {
        try {
            // Meload driver SQLite agar dikenali
            Class.forName(driver);
        } catch (ClassNotFoundException e) {
            throw new SQLException("SQLite JDBC Driver tidak ditemukan", e);
        }
        return DriverManager.getConnection(url);
    }
}