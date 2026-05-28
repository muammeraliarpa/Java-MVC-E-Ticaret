package com.eticaret.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    
    // Veritabanı bağlantı bilgileri
    private static final String URL = "jdbc:mysql://localhost:3306/ecommerce_db?useUnicode=true&characterEncoding=UTF-8";
    private static final String USER = "root";
    private static final String PASSWORD = ""; // XAMPP varsayılanında şifre yoktur

    public static Connection getConnection() {
        Connection connection = null;
        try {
            // MySQL sürücüsünü yüklüyoruz
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Bağlantıyı açıyoruz
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            System.out.println("MySQL Sürücüsü bulunamadı! lib klasörüne jar dosyasını eklediğinden emin ol.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Veritabanına bağlanılamadı! XAMPP üzerinden MySQL'in açık olduğundan emin ol.");
            e.printStackTrace();
        }
        return connection;
    }
}