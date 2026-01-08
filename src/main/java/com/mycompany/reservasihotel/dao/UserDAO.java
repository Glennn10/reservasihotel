package com.mycompany.reservasihotel.dao;
import com.mycompany.reservasihotel.entity.User;
import java.sql.*;

public class UserDAO {
    private final String URL = "jdbc:postgresql://localhost:5432/db_reservasi";
    private final String USER = "postgres";
    private final String PASS = "1"; 

    public User validate(String u, String p) {
        User user = null;
        try {
            Class.forName("org.postgresql.Driver");
            try (Connection conn = DriverManager.getConnection(URL, USER, PASS);
                 PreparedStatement ps = conn.prepareStatement("SELECT * FROM users WHERE username=? AND password=?")) {
                ps.setString(1, u);
                ps.setString(2, p);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    user = new User();
                    user.setId(rs.getInt("id")); // Mengambil ID dari database
                    user.setUsername(rs.getString("username"));
                    user.setRole(rs.getString("role"));
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return user;
    }

    public boolean registerUser(User newUser) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}