package com.eticaret.dao;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.HashMap;
import java.util.Map;

import com.eticaret.util.DBConnection;

public class AdminDAO {

    public Map<String, Integer> getDashboardStats() {
        Map<String, Integer> stats = new HashMap<>();
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            
            ResultSet rs1 = stmt.executeQuery("SELECT COUNT(*) FROM products");
            if (rs1.next()) stats.put("totalProducts", rs1.getInt(1));
            
            ResultSet rs2 = stmt.executeQuery("SELECT COUNT(*) FROM categories");
            if (rs2.next()) stats.put("totalCategories", rs2.getInt(1));
            
            ResultSet rs3 = stmt.executeQuery("SELECT COUNT(*) FROM users WHERE role = 'customer'");
            if (rs3.next()) stats.put("totalUsers", rs3.getInt(1));
            
            ResultSet rs4 = stmt.executeQuery("SELECT COUNT(*) FROM orders");
            if (rs4.next()) stats.put("totalOrders", rs4.getInt(1));
            
            ResultSet rs5 = stmt.executeQuery("SELECT COUNT(*) FROM orders WHERE status = 'Beklemede'");
            if (rs5.next()) stats.put("pendingOrders", rs5.getInt(1));

        } catch (SQLException e) {
            System.out.println("Admin istatistikleri çekilirken hata!");
            e.printStackTrace();
        }
        return stats;
    }
}