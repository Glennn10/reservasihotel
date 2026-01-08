package com.mycompany.reservasihotel.dao;

import com.mycompany.reservasihotel.entity.Kamar;
import java.sql.*;
import java.util.*;

/**
 * Data Access Object untuk entitas Kamar dan Reservasi.
 * Mengelola interaksi langsung dengan database PostgreSQL.
 */
public class KamarDAO {

    // Konfigurasi Database
    private final String URL = "jdbc:postgresql://localhost:5432/db_reservasi";
    private final String USER = "postgres";
    private final String PASS = "1";

    // Memastikan Driver PostgreSQL terpasang
    private void loadDriver() throws ClassNotFoundException {
        Class.forName("org.postgresql.Driver");
    }

    /**
     * Mengambil semua kamar yang memiliki status 'Available' atau 'Tersedia'.
     */
    public List<Kamar> getSemuaKamar() {
        List<Kamar> list = new ArrayList<>();
        String sql = "SELECT * FROM kamar WHERE status IN ('Available', 'Tersedia') ORDER BY id ASC";
        try {
            loadDriver();
            try (Connection conn = DriverManager.getConnection(URL, USER, PASS); 
                 Statement st = conn.createStatement(); 
                 ResultSet rs = st.executeQuery(sql)) {
                
                while (rs.next()) {
                    Kamar k = new Kamar();
                    k.setIdKamar(rs.getInt("id"));
                    k.setNomorKamar(rs.getString("nomor_kamar"));
                    k.setTipeKamar(rs.getString("tipe_kamar"));
                    k.setHarga(rs.getDouble("harga_per_malam"));
                    k.setStatus(rs.getString("status"));
                    list.add(k);
                }
            }
        } catch (Exception e) {
            System.out.println("Error getSemuaKamar: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Menyimpan data reservasi baru dan mengubah status kamar menjadi 'Reserved'.
     */
    public boolean simpanReservasi(String username, int idKamar, String tanggal) {
        Connection conn = null;
        try {
            loadDriver();
            conn = DriverManager.getConnection(URL, USER, PASS);
            conn.setAutoCommit(false); // Memulai transaksi

            // 1. Insert ke tabel reservasi
            String sqlRes = "INSERT INTO reservasi (username, id_kamar, tanggal_checkin, durasi) VALUES (?, ?, CAST(? AS DATE), 1)";
            try (PreparedStatement psRes = conn.prepareStatement(sqlRes)) {
                psRes.setString(1, username);
                psRes.setInt(2, idKamar);
                psRes.setString(3, tanggal);
                psRes.executeUpdate();
            }

            // 2. Update status kamar menjadi Reserved
            String sqlKamar = "UPDATE kamar SET status = 'Reserved' WHERE id = ?";
            try (PreparedStatement psKamar = conn.prepareStatement(sqlKamar)) {
                psKamar.setInt(1, idKamar);
                psKamar.executeUpdate();
            }

            conn.commit(); // Komit transaksi jika keduanya berhasil
            return true;
        } catch (Exception e) {
            if (conn != null) try { conn.rollback(); } catch (SQLException ex) { }
            e.printStackTrace();
            return false;
        } finally {
            if (conn != null) try { conn.close(); } catch (SQLException e) { }
        }
    }

    /**
     * Mengambil riwayat pemesanan berdasarkan username.
     */
    public List<Map<String, String>> getRiwayatOlehUser(String username) {
        List<Map<String, String>> list = new ArrayList<>();
        String sql = "SELECT k.id, k.nomor_kamar, k.tipe_kamar, r.tanggal_checkin, k.harga_per_malam "
                + "FROM reservasi r JOIN kamar k ON r.id_kamar = k.id "
                + "WHERE r.username = ? ORDER BY r.tanggal_checkin DESC";
        try {
            loadDriver();
            try (Connection conn = DriverManager.getConnection(URL, USER, PASS); 
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                
                ps.setString(1, username);
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    Map<String, String> map = new HashMap<>();
                    map.put("id_kamar_raw", String.valueOf(rs.getInt("id")));
                    map.put("nomor", rs.getString("nomor_kamar"));
                    map.put("tipe", rs.getString("tipe_kamar"));
                    map.put("tanggal", rs.getString("tanggal_checkin"));
                    map.put("harga", String.valueOf(rs.getDouble("harga_per_malam")));
                    list.add(map);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Menambahkan kamar baru ke dalam database (Fitur Kelola Properti).
     */
    public void insertKamar(Kamar baru) {
        String sql = "INSERT INTO kamar (nomor_kamar, tipe_kamar, harga_per_malam, status) VALUES (?, ?, ?, ?)";
        try {
            loadDriver();
            try (Connection conn = DriverManager.getConnection(URL, USER, PASS); 
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                
                ps.setString(1, baru.getNomorKamar());
                ps.setString(2, baru.getTipeKamar());
                ps.setDouble(3, baru.getHarga());
                ps.setString(4, "Available"); 
                ps.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /**
     * Membatalkan reservasi: menghapus data reservasi dan mengembalikan status kamar ke 'Available'.
     */
    public boolean cancelReservasi(int idKamar, String username) {
        Connection conn = null;
        try {
            loadDriver();
            conn = DriverManager.getConnection(URL, USER, PASS);
            conn.setAutoCommit(false); // Memulai transaksi

            // 1. Hapus baris reservasi spesifik
            String sqlDelete = "DELETE FROM reservasi WHERE id_kamar = ? AND username = ?";
            try (PreparedStatement psDelete = conn.prepareStatement(sqlDelete)) {
                psDelete.setInt(1, idKamar);
                psDelete.setString(2, username);
                psDelete.executeUpdate();
            }

            // 2. Kembalikan status kamar jadi Available
            String sqlUpdate = "UPDATE kamar SET status = 'Available' WHERE id = ?";
            try (PreparedStatement psUpdate = conn.prepareStatement(sqlUpdate)) {
                psUpdate.setInt(1, idKamar);
                psUpdate.executeUpdate();
            }

            conn.commit(); // Komit transaksi
            return true;
        } catch (Exception e) {
            if (conn != null) try { conn.rollback(); } catch (SQLException ex) { }
            e.printStackTrace();
            return false;
        } finally {
            if (conn != null) try { conn.close(); } catch (SQLException e) { }
        }
    }
}