package com.mycompany.reservasihotel.entity;

public class Kamar {
    private int idKamar;
    private String nomorKamar;
    private String tipeKamar;
    private double hargaPerMalam;
    private String status;

    public Kamar() {}

    public int getIdKamar() { return idKamar; }
    public void setIdKamar(int idKamar) { this.idKamar = idKamar; }
    public String getNomorKamar() { return nomorKamar; }
    public void setNomorKamar(String nomorKamar) { this.nomorKamar = nomorKamar; }
    public String getTipeKamar() { return tipeKamar; }
    public void setTipeKamar(String tipeKamar) { this.tipeKamar = tipeKamar; }
    public double getHargaPerMalam() { return hargaPerMalam; }
    public void setHargaPerMalam(double harga) { this.hargaPerMalam = harga; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    // Method alias agar pesan_kamar.jsp tidak error saat memanggil getHarga()
    public double getHarga() { return hargaPerMalam; }
    
    // Tambahan: Mengecek apakah statusnya benar-benar TERSEDIA
    public boolean isTersedia() {
        return "TERSEDIA".equalsIgnoreCase(this.status);
    }

    public void setHarga(double aDouble) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}