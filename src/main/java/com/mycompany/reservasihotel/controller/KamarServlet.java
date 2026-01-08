    package com.mycompany.reservasihotel.controller;

    import com.mycompany.reservasihotel.dao.KamarDAO;
    import com.mycompany.reservasihotel.entity.Kamar;
    import jakarta.servlet.ServletException;
    import jakarta.servlet.annotation.WebServlet;
    import jakarta.servlet.http.*;
    import java.io.IOException;

    @WebServlet("/kamar-action")
    public class KamarServlet extends HttpServlet {

        private KamarDAO kamarDAO = new KamarDAO();

        @Override
        protected void doPost(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {
            try {
                Kamar baru = new Kamar();
                // PASTIKAN name="nomorKamar" di dashboard.jsp sama persis
                baru.setNomorKamar(request.getParameter("nomorKamar"));
                baru.setTipeKamar(request.getParameter("tipeKamar"));
                baru.setStatus("Available");

                String hargaStr = request.getParameter("hargaPerMalam");
                if (hargaStr != null && !hargaStr.isEmpty()) {
                    baru.setHarga(Double.parseDouble(hargaStr));
                }

                kamarDAO.insertKamar(baru);
                // Redirect ke root (tanpa /pages/) sesuai gambar struktur folder kamu
                response.sendRedirect("dashboard.jsp?status=added");

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("dashboard.jsp?status=error");
            }
        }
    }
