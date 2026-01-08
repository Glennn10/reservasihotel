package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.dao.KamarDAO;
import com.mycompany.reservasihotel.entity.Kamar;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

/**
 * Servlet untuk menangani penambahan kamar baru dari halaman Dashboard.
 */
@WebServlet("/TambahKamarServlet")
public class TambahKamarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // 1. Ambil data dari form dashboard.jsp
            // Sesuai dengan atribut 'name' pada <input> di dashboard.jsp
            String nomorKamar = request.getParameter("nomorKamar");
            String tipeKamar = request.getParameter("tipeKamar");
            String hargaStr = request.getParameter("harga");

            // 2. Validasi input: Cek apakah ada data yang kosong atau null
            if (nomorKamar == null || nomorKamar.trim().isEmpty() || 
                tipeKamar == null || tipeKamar.trim().isEmpty() ||
                hargaStr == null || hargaStr.trim().isEmpty()) {
                
                System.out.println("DEBUG: Input form tidak lengkap.");
                response.sendRedirect("dashboard.jsp?status=error");
                return;
            }

            // 3. Konversi harga ke Double dengan pembersihan karakter
            double harga;
            try {
                // Hapus karakter non-angka (seperti titik, koma, atau Rp) jika user mengetik manual
                String cleanHarga = hargaStr.replaceAll("[^\\d.]", "");
                harga = Double.parseDouble(cleanHarga);
            } catch (NumberFormatException nfe) {
                System.out.println("DEBUG: Format harga tidak valid: " + hargaStr);
                response.sendRedirect("dashboard.jsp?status=error");
                return;
            }

            // 4. Masukkan data ke Entity Kamar
            Kamar baru = new Kamar();
            baru.setNomorKamar(nomorKamar.trim());
            baru.setTipeKamar(tipeKamar.trim());
            baru.setHarga(harga);
            // Status default diset 'Available' agar langsung muncul di daftar reservasi
            baru.setStatus("Available"); 

            // 5. Simpan ke Database melalui KamarDAO
            KamarDAO dao = new KamarDAO();
            
            /* Tips: Jika insertKamar di DAO diubah menjadi mengembalikan boolean, 
               Anda bisa mengeceknya di sini. Namun dengan struktur saat ini:
            */
            dao.insertKamar(baru);

            // 6. Redirect sukses
            System.out.println("DEBUG: Berhasil menambahkan kamar nomor: " + nomorKamar);
            response.sendRedirect("dashboard.jsp?status=success");

        } catch (Exception e) {
            // Log error ke konsol/Output NetBeans untuk debugging
            System.err.println("CRITICAL ERROR di TambahKamarServlet: " + e.getMessage());
            e.printStackTrace();
            
            // Kirim status error ke UI
            response.sendRedirect("dashboard.jsp?status=error");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Mencegah akses langsung via URL (GET), arahkan kembali ke dashboard
        response.sendRedirect("dashboard.jsp");
    }
}