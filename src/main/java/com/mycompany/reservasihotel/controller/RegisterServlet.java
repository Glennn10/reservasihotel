package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.dao.UserDAO;
import com.mycompany.reservasihotel.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        User newUser = new User();
        newUser.setUsername(request.getParameter("username"));
        newUser.setPassword(request.getParameter("password"));
        newUser.setRole("GUEST");

        boolean success = userDAO.registerUser(newUser);

        if (success) {
            // Kembali ke login di folder pages
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp?success=1");
        } else {
            // Gagal, kembali ke register
            response.sendRedirect(request.getContextPath() + "/pages/register.jsp?error=1");
        }
    }
}