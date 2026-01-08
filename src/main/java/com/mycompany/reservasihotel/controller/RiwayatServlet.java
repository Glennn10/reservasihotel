package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.dao.KamarDAO;
import com.mycompany.reservasihotel.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/riwayat")
public class RiwayatServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userSession");
        if (user == null) {
            response.sendRedirect("login.jsp"); // Sesuaikan path login
            return;
        }

        KamarDAO dao = new KamarDAO();
        // AMBIL DATA DULU: Panggil method DAO untuk riwayat
        List<Map<String, String>> riwayatList = dao.getRiwayatOlehUser(user.getUsername());
        
        // SIMPAN KE REQUEST: Agar bisa dibaca oleh JSTL/Scriptlet di riwayat.jsp
        request.setAttribute("riwayatList", riwayatList);
        
        // Cukup panggil satu kali dispatcher
        request.getRequestDispatcher("riwayat.jsp").forward(request, response);
    }
}
