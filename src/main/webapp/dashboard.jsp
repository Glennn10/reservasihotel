<%@page import="com.mycompany.reservasihotel.entity.User"%>
<%
    // Proteksi Halaman: Cek apakah user sudah login
    User user = (User) session.getAttribute("userSession");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard | Grand Deluxe</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <style>
            /* Custom scrollbar untuk estetika dashboard */
            ::-webkit-scrollbar { width: 5px; }
            ::-webkit-scrollbar-track { background: #f1f1f1; }
            ::-webkit-scrollbar-thumb { background: #C5A059; border-radius: 10px; }
        </style>
    </head>
    <body class="bg-gray-100 flex h-screen overflow-hidden p-4">

        <aside class="w-72 bg-black text-white p-8 flex flex-col justify-between rounded-[2.5rem] shadow-2xl">
            <div>
                <div class="text-2xl font-serif font-bold mb-12 text-center">
                    Grand<span class="text-[#C5A059]">Deluxe</span>
                </div>
                <nav class="space-y-4">
                    <a href="dashboard.jsp" class="flex items-center p-4 bg-[#C5A059] rounded-2xl text-black font-bold transition">
                        <i class="fas fa-th-large mr-3"></i> Dashboard
                    </a>
                    <a href="pesan_kamar.jsp" class="flex items-center p-4 hover:bg-gray-900 rounded-2xl transition text-gray-400 hover:text-white">
                        <i class="fas fa-bed mr-3"></i> Pesan Kamar
                    </a>
                    <a href="${pageContext.request.contextPath}/riwayat" class="flex items-center p-4 hover:bg-gray-900 rounded-2xl transition text-gray-400 hover:text-white">
                        <i class="fas fa-history mr-3"></i> Riwayat
                    </a>
                </nav>
            </div>

            <a href="logout.jsp" class="flex items-center p-4 text-red-400 hover:bg-red-900/20 rounded-2xl transition font-bold">
                <i class="fas fa-sign-out-alt mr-3"></i> Keluar
            </a>
        </aside>

        <main class="flex-1 px-10 py-6 overflow-y-auto">
            <header class="flex justify-between items-center mb-10">
                <div>
                    <h1 class="text-3xl font-serif font-bold text-gray-900">Halo, <%= user.getUsername()%></h1>
                    <p class="text-gray-500 text-sm mt-1">Selamat datang kembali di hunian eksklusif Anda.</p>
                </div>
                
                <div class="flex items-center space-x-4">
                    <%
                        String status = request.getParameter("status");
                        if ("success".equals(status)) {
                    %>
                    <div class="bg-green-100 text-green-700 px-4 py-2 rounded-xl text-xs font-bold animate-bounce border border-green-200">
                        <i class="fas fa-check-circle mr-1"></i> Kamar Berhasil Ditambahkan!
                    </div>
                    <% } else if ("error".equals(status)) { %>
                    <div class="bg-red-100 text-red-700 px-4 py-2 rounded-xl text-xs font-bold animate-pulse border border-red-200">
                        <i class="fas fa-times-circle mr-1"></i> Gagal! Periksa inputan Anda.
                    </div>
                    <% } %>

                    <div class="bg-white px-6 py-3 rounded-2xl shadow-sm text-xs border font-bold text-gray-700">
                        <i class="fas fa-crown text-[#C5A059] mr-2"></i> MEMBER ELITE
                    </div>
                </div>
            </header>

            <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                <a href="pesan_kamar.jsp" class="group p-8 bg-white rounded-[2rem] border border-transparent hover:border-[#C5A059] shadow-sm hover:shadow-xl transition-all duration-500">
                    <div class="w-14 h-14 bg-gray-50 rounded-2xl flex items-center justify-center text-2xl mb-6 group-hover:bg-[#C5A059] transition-colors">🛎️</div>
                    <h3 class="font-bold text-lg mb-2 text-gray-900">Reservasi Baru</h3>
                    <p class="text-xs text-gray-400 leading-relaxed">Pesan suite impian Anda dengan layanan butler pribadi.</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/riwayat" class="group p-8 bg-white rounded-[2rem] border border-transparent hover:border-[#C5A059] shadow-sm hover:shadow-xl transition-all duration-500">
                    <div class="w-14 h-14 bg-gray-50 rounded-2xl flex items-center justify-center text-2xl mb-6 group-hover:bg-[#C5A059] transition-colors">📜</div>
                    <h3 class="font-bold text-lg mb-2 text-gray-900">Riwayat Inap</h3>
                    <p class="text-xs text-gray-400 leading-relaxed">Lihat kenangan kunjungan Anda dan kelola invoice.</p>
                </a>
                
                <div class="group p-8 bg-white rounded-[2rem] border border-transparent shadow-sm opacity-60 cursor-not-allowed">
                    <div class="w-14 h-14 bg-gray-50 rounded-2xl flex items-center justify-center text-2xl mb-6">🍽️</div>
                    <h3 class="font-bold text-lg mb-2 text-gray-900">Dining Services</h3>
                    <p class="text-xs text-gray-400 leading-relaxed">Layanan antar makanan gourmet ke kamar Anda. (Coming Soon)</p>
                </div>
            </div>

            <div class="mt-12 bg-white rounded-[2.5rem] p-10 shadow-sm border border-gray-100">
                <div class="flex items-center mb-8">
                    <div class="w-10 h-10 bg-black text-[#C5A059] rounded-xl flex items-center justify-center mr-4 shadow-lg">
                        <i class="fas fa-plus"></i>
                    </div>
                    <h2 class="text-2xl font-serif font-bold text-gray-900">Kelola Properti</h2>
                </div>

                <form action="TambahKamarServlet" method="POST" class="grid grid-cols-1 md:grid-cols-4 gap-6">
                    <div class="space-y-2">
                        <label class="text-xs font-bold text-gray-400 uppercase tracking-wider">Nomor Kamar</label>
                        <input type="text" name="nomorKamar" placeholder="Contoh: 101" required 
                               class="w-full p-4 bg-gray-50 rounded-2xl border-none focus:ring-2 focus:ring-[#C5A059] outline-none transition">
                    </div>
                    
                    <div class="space-y-2">
                        <label class="text-xs font-bold text-gray-400 uppercase tracking-wider">Tipe Suite</label>
                        <select name="tipeKamar" class="w-full p-4 bg-gray-50 rounded-2xl border-none focus:ring-2 focus:ring-[#C5A059] outline-none cursor-pointer">
                            <option value="Ocean Silk Suite">Ocean Silk Suite</option>
                            <option value="Presidential Loft">Presidential Loft</option>
                            <option value="Zen Garden Villa">Zen Garden Villa</option>
                        </select>
                    </div>
                    
                    <div class="space-y-2">
                        <label class="text-xs font-bold text-gray-400 uppercase tracking-wider">Harga per Malam (RP)</label>
                        <input type="number" name="harga" placeholder="0" required 
                               class="w-full p-4 bg-gray-50 rounded-2xl border-none focus:ring-2 focus:ring-[#C5A059] outline-none transition">
                    </div>
                    
                    <div class="flex items-end">
                        <button type="submit" class="w-full bg-black text-[#C5A059] p-4 rounded-2xl font-bold hover:bg-gray-800 transition transform hover:scale-[1.02] active:scale-95 shadow-lg">
                            Daftarkan Kamar
                        </button>
                    </div>
                </form>
            </div>
            
            <footer class="mt-12 text-center text-gray-400 text-xs pb-6">
                &copy; 2026 Grand Deluxe Luxury Hotels. All Rights Reserved.
            </footer>
        </main>
    </body>
</html>