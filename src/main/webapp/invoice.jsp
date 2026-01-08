<%@page import="java.util.Map"%>
<%@page import="com.mycompany.reservasihotel.entity.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Map<String, String> item = (Map<String, String>) request.getAttribute("item");
    User user = (User) request.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Invoice - <%= item.get("nomor") %></title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>@media print { .no-print { display: none; } body { background: white; p: 0; } }</style>
</head>
<body class="bg-gray-100 p-10 font-sans">

    <div class="max-w-3xl mx-auto bg-white p-16 shadow-2xl rounded-[3rem] border border-gray-100 relative overflow-hidden">
        
        <div class="absolute top-0 right-0 w-32 h-32 bg-[#C5A059]/5 rounded-bl-full"></div>

        <div class="flex justify-between items-start border-b border-gray-100 pb-12 relative">
            <div>
                <h1 class="text-3xl font-serif font-bold text-gray-900 italic">Grand<span class="text-[#C5A059]">Deluxe</span></h1>
                <p class="text-gray-400 text-xs mt-2 tracking-widest uppercase">The Pinnacle of Luxury</p>
            </div>
            <div class="text-right">
                <h2 class="text-xs font-bold uppercase text-[#C5A059] tracking-[0.3em]">Official Invoice</h2>
                <p class="text-xl font-bold text-gray-900 mt-1">#INV-<%= System.currentTimeMillis() / 10000 %></p>
            </div>
        </div>

        <div class="grid grid-cols-2 gap-12 py-12">
            <div>
                <p class="text-[10px] uppercase font-bold text-gray-400 tracking-widest mb-3">Guest Details</p>
                <p class="text-lg font-bold text-gray-900"><%= user.getUsername() %></p>
                <p class="text-gray-500 text-sm mt-1 italic leading-relaxed">Jl. Kemang Raya No. 10,<br>Jakarta Selatan, Indonesia</p>
            </div>
            <div class="text-right">
                <p class="text-[10px] uppercase font-bold text-gray-400 tracking-widest mb-3">Check-in Date</p>
                <p class="text-lg font-bold text-gray-900"><%= item.get("tanggal") %></p>
            </div>
        </div>

        <div class="py-8">
            <table class="w-full">
                <thead>
                    <tr class="text-gray-400 text-[10px] uppercase font-bold tracking-widest border-b border-gray-50">
                        <th class="py-4 text-left">Description</th>
                        <th class="py-4 text-right">Total Amount</th>
                    </tr>
                </thead>
                <tbody class="text-gray-700">
                    <tr>
                        <td class="py-8">
                            <span class="font-bold text-gray-900 text-lg"><%= item.get("tipe") %></span>
                            <p class="text-xs text-gray-400 mt-1">Exclusive room service & butler included (No. #<%= item.get("nomor") %>)</p>
                        </td>
                        <td class="py-8 text-right font-black text-gray-900 text-lg">
                            Rp <%= String.format("%,.0f", Double.parseDouble(item.get("harga"))) %>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="bg-black p-10 rounded-[2rem] flex justify-between items-center mt-6 shadow-xl border border-[#C5A059]/20">
            <div>
                <span class="text-[10px] uppercase font-bold tracking-[0.3em] text-[#C5A059]">Total Paid</span>
                <p class="text-xs text-gray-500 mt-1">Taxes and fees included</p>
            </div>
            <span class="text-3xl font-black text-white italic font-serif">Rp <%= String.format("%,.0f", Double.parseDouble(item.get("harga"))) %></span>
        </div>

        <div class="mt-12 text-center">
            <p class="text-gray-400 text-[10px] uppercase tracking-widest italic">Thank you for your visit, <%= user.getUsername() %></p>
        </div>

        <div class="mt-12 flex gap-4 no-print justify-center border-t border-gray-50 pt-10">
            <button onclick="window.print()" class="bg-black text-white px-10 py-4 rounded-2xl font-bold hover:bg-gray-800 transition shadow-lg text-xs uppercase tracking-widest">
                <i class="fas fa-print mr-2"></i> Print Document
            </button>
            <a href="riwayat" class="border border-gray-200 text-gray-500 px-10 py-4 rounded-2xl font-bold hover:bg-gray-50 transition text-xs uppercase tracking-widest">
                Close
            </a>
        </div>
    </div>

</body>
</html>