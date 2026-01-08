<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - GrandDeluxe</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="h-screen flex items-center justify-center bg-gray-100 p-4">
    <div class="bg-white p-10 rounded-[2.5rem] shadow-2xl w-full max-w-md text-center border">
        
        <h1 class="text-3xl font-serif font-bold mb-8">
            Grand<span class="text-[#C5A059]">Deluxe</span>
        </h1>

        <form action="${pageContext.request.contextPath}/LoginServlet" method="POST" class="space-y-6">
            <div class="text-left">
                <label class="text-[10px] font-bold text-gray-400 uppercase mb-2 block ml-2">Username</label>
                <input type="text" name="username" required 
                       class="w-full bg-gray-50 p-4 rounded-2xl outline-none focus:ring-2 focus:ring-[#C5A059] transition">
            </div>

            <div class="text-left">
                <label class="text-[10px] font-bold text-gray-400 uppercase mb-2 block ml-2">Password</label>
                <input type="password" name="password" required 
                       class="w-full bg-gray-50 p-4 rounded-2xl outline-none focus:ring-2 focus:ring-[#C5A059] transition">
            </div>

            <button type="submit" 
                    class="w-full bg-black text-white py-4 rounded-2xl font-bold hover:bg-gray-800 transition shadow-lg uppercase tracking-widest">
                Masuk
            </button>
        </form>

        <p class="mt-8 text-sm text-gray-500">
            Belum punya akun? 
            <a href="register.jsp" class="text-[#C5A059] font-bold hover:underline">Daftar Sekarang</a>
        </p>
    </div>
</body>
</html>