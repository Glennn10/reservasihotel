package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.dao.KamarDAO;
import com.mycompany.reservasihotel.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/cetak-invoice")
public class InvoiceServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userSession");
        
        if (user == null) {
            response.sendRedirect("pages/login.jsp");
            return;
        }

        String idKamar = request.getParameter("idKamar");
        String tanggal = request.getParameter("tanggal");

        KamarDAO dao = new KamarDAO();
        // Kita ambil data riwayat user lalu filter yang spesifik kamar & tanggal ini
        List<Map<String, String>> riwayat = dao.getRiwayatOlehUser(user.getUsername());
        Map<String, String> invoiceData = null;

        for (Map<String, String> r : riwayat) {
            if (r.get("id_kamar_raw").equals(idKamar) && r.get("tanggal").equals(tanggal)) {
                invoiceData = r;
                break;
            }
        }

        if (invoiceData != null) {
            request.setAttribute("item", invoiceData);
            request.setAttribute("user", user);
            request.getRequestDispatcher("invoice.jsp").forward(request, response);
        } else {
            response.sendRedirect("riwayat?error=notfound");
        }
    }
}