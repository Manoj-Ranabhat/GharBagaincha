<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<script src="https://cdn.tailwindcss.com"></script>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Menu</title>
</head>
<body>

<!-- Navbar -->
<nav class="bg-white shadow-md sticky top-0 z-50">
    <div class="container mx-auto px-6 py-4 flex justify-between items-center">
        <!-- Logo / Brand -->
        <a href="${pageContext.request.contextPath}/home" class="flex items-center space-x-3">
            <img src="${pageContext.request.contextPath}/uploads/product_image/logo3.png"
                 alt="GharBagaincha Logo" class="h-12 w-auto">
            <span class="text-3xl font-extrabold text-gray-800">GharBagaincha</span>
        </a>

        <!-- Menu Items -->
        <div class="space-x-8 text-gray-700 font-large">
            <a href="${pageContext.request.contextPath}/home"
               class="hover:text-yellow-500 transition-colors duration-200">Home</a>
            <a href="${pageContext.request.contextPath}/about"
               class="hover:text-yellow-500 transition-colors duration-200">About</a>
            <a href="${pageContext.request.contextPath}/product"
               class="hover:text-yellow-500 transition-colors duration-200">Products</a>
            <a href="${pageContext.request.contextPath}/contact"
               class="hover:text-yellow-500 transition-colors duration-200">Contact</a>
            <a href="${pageContext.request.contextPath}/register"
               class="hover:text-yellow-500 transition-colors duration-200">Register</a>
            <a href="${pageContext.request.contextPath}/login"
               class="hover:text-yellow-500 transition-colors duration-200">Login</a>
        </div>
    </div>
</nav>

</body>
</html>
