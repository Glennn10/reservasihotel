<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Riwayat | GrandDeluxe</title>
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
                    <a href="pesan_kamar.jsp" class="flex items-center p-4 hover:bg-gray-900 rounded-2xl transition text-gray-400 hover:text-white">
                        <i class="fas fa-bed mr-3"></i> Pesan Kamar
                    </a>
                    <a href="riwayat" class="flex items-center p-4 bg-[#C5A059] rounded-2xl text-black font-bold">
                        <i class="fas fa-history mr-3"></i> Riwayat
                    </a>
                </nav>
            </div>
            <a href="logout.jsp" class="flex items-center p-4 text-red-400 hover:bg-red-900/20 rounded-2xl transition font-bold">
                <i class="fas fa-sign-out-alt mr-3"></i> Logout
            </a>
        </aside>

        <main class="flex-1 px-10 py-6 overflow-y-auto">
            <header class="flex justify-between items-center mb-10">
                <div>
                    <h1 class="text-3xl font-serif font-bold text-gray-900">Riwayat Reservasi</h1>
                    <p class="text-gray-500 text-sm mt-1">Daftar perjalanan menginap Anda bersama kami.</p>
                </div>
            </header>

            <div class="bg-white rounded-[2.5rem] shadow-sm border border-gray-100 overflow-hidden">
                <table class="w-full text-left">
                    <thead>
                        <tr class="border-b border-gray-50">
                            <th class="px-8 py-6 text-[10px] font-bold text-gray-400 uppercase tracking-[0.2em]">Check-in Date</th>
                            <th class="px-8 py-6 text-[10px] font-bold text-gray-400 uppercase tracking-[0.2em]">Room Detail</th>
                            <th class="px-8 py-6 text-[10px] font-bold text-gray-400 uppercase tracking-[0.2em] text-right">Total Price</th>
                            <th class="px-8 py-6 text-[10px] font-bold text-gray-400 uppercase tracking-[0.2em] text-center">Status</th>
                            <th class="px-8 py-6 text-[10px] font-bold text-gray-400 uppercase tracking-[0.2em] text-center">Action</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-50">
                        <%
                            // Pastikan nama atribut "riwayatList" sama dengan di Servlet
                            List<Map<String, String>> riwayat = (List<Map<String, String>>) request.getAttribute("riwayatList");
                            if (riwayat != null && !riwayat.isEmpty()) {
                                for (Map<String, String> r : riwayat) {
                        %>
                        <tr class="hover:bg-gray-50 transition-colors">
                            <td class="px-8 py-6 text-sm font-bold text-gray-700">
                                <%= r.get("tanggal")%>
                            </td>
                            <td class="px-8 py-6">
                                <div class="text-sm font-bold text-gray-900"><%= r.get("tipe")%></div>
                                <div class="text-[10px] text-gray-400 font-mono mt-0.5">Room #<%= r.get("nomor")%></div>
                            </td>
                            <td class="px-8 py-6 text-sm text-right font-black text-gray-900">
                                Rp <%= String.format("%,.0f", Double.parseDouble(r.get("harga")))%>
                            </td>
                            <td class="px-8 py-6 text-center">
                                <span class="px-4 py-1.5 text-[10px] font-bold uppercase tracking-widest text-[#C5A059] bg-[#C5A059]/10 rounded-full border border-[#C5A059]/20">
                                    Confirmed
                                </span>
                            </td>
                            <td class="px-8 py-6 text-center">
                                <%-- Gunakan id_kamar_raw sesuai put di DAO --%>
                                <a href="cancel-booking?idKamar=<%= r.get("id_kamar_raw")%>" 
                                   onclick="return confirm('Batalkan pesanan ini?')"
                                   class="inline-flex items-center text-[10px] font-bold uppercase text-red-400 hover:text-red-600 tracking-widest transition-colors">
                                    <i class="fas fa-times mr-1"></i> Cancel
                                </a>
                            </td>
                        </tr>
                        <%
                            }
                        } else {
                        %>
                        <tr>
                            <td colspan="6" class="px-8 py-20 text-center">
                                <p class="text-gray-400 font-serif italic">Belum ada riwayat pemesanan.</p>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </main>
    </body>
</html>