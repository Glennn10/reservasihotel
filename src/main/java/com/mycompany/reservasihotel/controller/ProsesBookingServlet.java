package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.dao.KamarDAO;
import com.mycompany.reservasihotel.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ProsesBookingServlet")
public class ProsesBookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userSession");
        
        // 1. Proteksi: Cek apakah user sudah login
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 2. Ambil parameter dari form pesan_kamar.jsp
        String idKamarStr = request.getParameter("idKamar");
        String tanggal = request.getParameter("tanggal");
        String username = user.getUsername(); // Ambil username dari session

        // 3. Validasi input tidak boleh kosong
        if (idKamarStr == null || idKamarStr.isEmpty() || tanggal == null || tanggal.isEmpty()) {
            response.sendRedirect("pesan_kamar.jsp?status=invalid");
            return;
        }

        try {
            // Konversi ID Kamar ke Integer
            int idKamar = Integer.parseInt(idKamarStr);
            
            KamarDAO dao = new KamarDAO();
            
            // 4. Jalankan simpanReservasi di Database
            // Method ini akan: Insert ke tabel reservasi & Update status kamar jadi 'Reserved'
            boolean sukses = dao.simpanReservasi(username, idKamar, tanggal);

            if (sukses) {
                // Berhasil: Lempar ke Servlet Riwayat (bukan riwayat.jsp) agar data di-load
                response.sendRedirect(request.getContextPath() + "/riwayat");
            } else {
                // Gagal: Kembali ke halaman pesan dengan pesan error
                response.sendRedirect("pesan_kamar.jsp?status=failed");
            }
            
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("pesan_kamar.jsp?status=error");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Jika diakses lewat GET, lempar ke dashboard
        response.sendRedirect("dashboard.jsp");
    }
}