    package com.mycompany.reservasihotel.controller;

    import com.mycompany.reservasihotel.dao.UserDAO;
    import com.mycompany.reservasihotel.entity.User;
    import jakarta.servlet.ServletException;
    import jakarta.servlet.annotation.WebServlet;
    import jakarta.servlet.http.*;
    import java.io.IOException;

    @WebServlet("/LoginServlet")
    public class LoginServlet extends HttpServlet {
        private UserDAO userDAO = new UserDAO();

        @Override
        protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            String uParam = request.getParameter("username");
            String pParam = request.getParameter("password");
            User user = userDAO.validate(uParam, pParam);

            if (user != null) {
                request.getSession().setAttribute("userSession", user);
                response.sendRedirect("dashboard.jsp");
            } else {
                response.sendRedirect("pages/login.jsp?error=1");
            }
        }
    }