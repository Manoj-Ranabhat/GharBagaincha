<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<nav class="bg-white shadow-md sticky top-0 z-50">
    <div class="container mx-auto px-6 py-4 flex justify-between items-center">
        <a href="${pageContext.request.contextPath}/user/home" class="flex items-center space-x-3">
            <img src="${pageContext.request.contextPath}/uploads/product_image/logo3.png" alt="GharBagaincha Logo" class="h-12 w-auto">
            <span class="text-3xl font-extrabold text-gray-800">GharBagaincha</span>
        </a>

        <div class="space-x-6 text-gray-700 font-large flex items-center">
            <a href="${pageContext.request.contextPath}/user/home" class="hover:text-yellow-500 transition">Home</a>
            <a href="${pageContext.request.contextPath}/user/about" class="hover:text-yellow-500 transition">About</a>
            <a href="${pageContext.request.contextPath}/user/product" class="hover:text-yellow-500 transition">Products</a>
            <a href="${pageContext.request.contextPath}/user/contact" class="hover:text-yellow-500 transition">Contact</a>

            <!-- Cart Icon -->
            <a href="${pageContext.request.contextPath}/user/cart/view" class="hover:text-yellow-500 transition relative">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none"
                     viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                          d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2 9m12-9l2 9m-6-9v9"/>
                </svg>
            </a>

             <a href="${pageContext.request.contextPath}/user/orders" class="hover:text-yellow-500 transition">Orders</a>
              <a href="${pageContext.request.contextPath}/user/profile" class="hover:text-yellow-500 transition">Profile</a>

            <a href="${pageContext.request.contextPath}/logout" class="hover:text-yellow-500 transition">Logout</a>
        </div>
    </div>
</nav>
