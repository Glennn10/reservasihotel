<%@page import="com.mycompany.reservasihotel.entity.Kamar"%>
<%@page import="com.mycompany.reservasihotel.dao.KamarDAO"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pesan Kamar | GrandDeluxe</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-gray-100 flex h-screen overflow-hidden p-4">

    <aside class="w-72 bg-black text-white p-8 flex flex-col justify-between rounded-[2.5rem] shadow-2xl">
        <div>
            <div class="text-2xl font-serif font-bold mb-12 text-center">
                Grand<span class="text-[#C5A059]">Deluxe</span>
            </div>
            <nav class="space-y-4">
                <a href="dashboard.jsp" class="flex items-center p-4 hover:bg-gray-900 rounded-2xl transition text-gray-400 hover:text-white">
                    <i class="fas fa-th-large mr-3"></i> Dashboard
                </a>
                <a href="pesan_kamar.jsp" class="flex items-center p-4 bg-[#C5A059] rounded-2xl text-black font-bold shadow-lg">
                    <i class="fas fa-bed mr-3"></i> Pesan Kamar
                </a>
                <%-- Gunakan link ke servlet riwayat agar data ter-load --%>
                <a href="riwayat" class="flex items-center p-4 hover:bg-gray-900 rounded-2xl transition text-gray-400 hover:text-white">
                    <i class="fas fa-history mr-3"></i> Riwayat
                </a>
            </nav>
        </div>
        <a href="logout.jsp" class="flex items-center p-4 text-red-400 hover:bg-red-900/20 rounded-2xl transition font-bold">
            <i class="fas fa-sign-out-alt mr-3"></i> Logout
        </a>
    </aside>

    <main class="flex-1 px-10 py-6 overflow-y-auto">
        <header class="mb-10 flex justify-between items-end">
            <div>
                <h1 class="text-3xl font-serif font-bold text-gray-900">Cari Kamar Inap</h1>
                <p class="text-gray-500 text-sm mt-1">Temukan kenyamanan terbaik untuk istirahat Anda.</p>
            </div>
            
            <%-- Alert Notifikasi --%>
            <% if(request.getParameter("status") != null && request.getParameter("status").equals("failed")) { %>
                <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 rounded-xl text-xs font-bold animate-pulse">
                    <i class="fas fa-exclamation-circle mr-2"></i> Gagal reservasi. Silakan coba lagi.
                </div>
            <% } %>
        </header>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            <%
                try {
                    KamarDAO dao = new KamarDAO();
                    // Method ini harus mengambil semua kamar yang statusnya 'Available' atau 'Tersedia'
                    List<Kamar> listKamar = dao.getSemuaKamar(); 
                    if(listKamar != null && !listKamar.isEmpty()) { 
                        for(Kamar k : listKamar) { 
            %>
            <div class="bg-white rounded-[2rem] shadow-sm border border-gray-100 overflow-hidden hover:shadow-xl transition-all duration-500 group">
                <div class="h-52 bg-gray-50 relative overflow-hidden">
                    <div class="flex items-center justify-center h-full group-hover:scale-110 transition-transform duration-700">
                        <i class="fas fa-hotel text-6xl text-gray-200"></i>
                    </div>
                    <%-- Cek status kamar untuk label --%>
                    <% if("Reserved".equals(k.getStatus())) { %>
                        <span class="absolute top-6 right-6 bg-red-500 text-white text-[10px] font-bold px-4 py-1.5 rounded-full uppercase tracking-widest shadow-lg">Reserved</span>
                    <% } else { %>
                        <span class="absolute top-6 right-6 bg-black text-[#C5A059] text-[10px] font-bold px-4 py-1.5 rounded-full uppercase tracking-widest shadow-lg border border-[#C5A059]/30">Available</span>
                    <% } %>
                </div>
                
                <div class="p-8">
                    <div class="mb-6">
                        <span class="text-[10px] font-bold text-[#C5A059] uppercase tracking-widest">Luxurious Suite</span>
                        <h3 class="text-2xl font-serif font-bold text-gray-900 mt-1"><%= k.getTipeKamar() %></h3>
                        <p class="text-[10px] text-gray-400 font-mono mt-1 italic">Room: <%= k.getNomorKamar() %></p>
                    </div>

                    <div class="mb-6">
                        <p class="text-[10px] uppercase font-bold text-gray-400 tracking-wider">Price per night</p>
                        <p class="text-2xl font-black text-gray-900">Rp <%= String.format("%,.0f", k.getHarga()) %></p>
                    </div>

                    <%-- Form mengarah ke ProsesBookingServlet --%>
                    <form action="ProsesBookingServlet" method="POST" class="space-y-4">
                        <%-- k.getIdKamar() harus mengembalikan ID dari kolom 'id' di database kamu --%>
                        <input type="hidden" name="idKamar" value="<%= k.getIdKamar() %>">
                        
                        <div class="space-y-2">
                            <label class="text-[10px] font-bold text-gray-400 uppercase ml-1">Pilih Tanggal Inap</label>
                            <input type="date" name="tanggal" required 
                                   class="w-full bg-gray-50 p-4 rounded-2xl outline-none focus:ring-2 focus:ring-[#C5A059] transition text-sm">
                        </div>

                        <% if("Reserved".equals(k.getStatus())) { %>
                            <button type="button" disabled class="w-full bg-gray-200 text-gray-400 font-bold py-4 rounded-2xl cursor-not-allowed text-xs uppercase tracking-widest">
                                Room Fully Booked
                            </button>
                        <% } else { %>
                            <button type="submit" class="w-full bg-black text-white font-bold py-4 rounded-2xl hover:bg-[#C5A059] hover:text-black transition-all shadow-lg text-xs uppercase tracking-[0.2em]">
                                Confirm Reservation
                            </button>
                        <% } %>
                    </form>
                </div>
            </div>
            <% 
                        } // Tutup loop for
                    } else { 
            %>
            <div class="col-span-full py-20 text-center bg-white rounded-[2.5rem] border-2 border-dashed border-gray-200">
                <i class="fas fa-bed text-6xl text-gray-200 mb-4"></i>
                <p class="text-gray-500 font-serif italic text-lg">Belum ada kamar yang tersedia.</p>
            </div>
            <% 
                    } // Tutup else
                } catch (Exception e) {
                    out.println("<div class='col-span-full p-8 bg-red-50 text-red-500 rounded-[2rem]'>Error: " + e.getMessage() + "</div>");
                }
            %>
        </div>
    </main>
</body>
</html>