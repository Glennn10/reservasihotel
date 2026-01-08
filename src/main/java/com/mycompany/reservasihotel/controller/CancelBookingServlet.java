package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.dao.KamarDAO;
import com.mycompany.reservasihotel.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/cancel-booking")
public class CancelBookingServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("userSession");
        String idKamar = request.getParameter("idKamar");

        if (user != null && idKamar != null) {
            new KamarDAO().cancelReservasi(Integer.parseInt(idKamar), user.getUsername());
        }
        response.sendRedirect("riwayat");
    }
}