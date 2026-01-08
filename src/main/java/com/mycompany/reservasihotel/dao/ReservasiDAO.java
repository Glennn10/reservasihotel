package com.mycompany.reservasihotel.dao;
import java.sql.*;

public class ReservasiDAO {
    public boolean simpanReservasi(String nama, String kamar, String tgl) {
        try (Connection conn = DatabaseConfig.getConnection()) {
            String sql = "INSERT INTO reservations (nama_tamu, nomor_kamar, tanggal) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, nama);
            ps.setString(2, kamar);
            ps.setDate(3, java.sql.Date.valueOf(tgl));
            return ps.executeUpdate() > 0;
        } catch (Exception e) { return false; }
    }
}