package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.dao.KamarDAO;
import com.mycompany.reservasihotel.entity.Kamar;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "LandingPageServlet", urlPatterns = {"/home"})
public class LandingPageServlet extends HttpServlet {
    
    private final KamarDAO kamarDAO = new KamarDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // 1. Ambil data kamar dari DAO
            List<Kamar> daftarKamar = kamarDAO.getSemuaKamar();
            
            // 2. Simpan di request attribute
            request.setAttribute("listKamar", daftarKamar);
            
            // 3. Cek status login (opsional untuk header)
            // User user = (User) request.getSession().getAttribute("user");
            
            // 4. Forward ke index.jsp yang ada di root webapp
            request.getRequestDispatcher("index.jsp").forward(request, response);
            
        } catch (Exception e) {
            // Log error dan arahkan ke halaman error jika terjadi masalah database
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Gagal memuat data kamar.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}