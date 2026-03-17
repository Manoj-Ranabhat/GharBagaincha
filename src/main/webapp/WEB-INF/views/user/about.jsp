<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>About Us - GharBagaincha</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 font-sans">

    <!-- Navbar -->
    <%@ include file="menu.jsp"%>

    <!-- HERO SECTION -->
    <section class="bg-green-700 text-white py-10 shadow-md">
        <div class="max-w-6xl mx-auto text-center px-5">
            <h1 class="text-5xl md:text-6xl font-extrabold mb-3 tracking-wide">About GharBagaincha</h1>
            <p class="text-lg md:text-xl text-green-200">Bringing nature and life into your home with beautiful indoor plants and gamalas.</p>
        </div>
    </section>

    <!-- ABOUT US SECTION -->
    <section class="bg-green-50 py-16">
        <div class="max-w-7xl mx-auto px-6 flex flex-col md:flex-row items-center gap-8">
            
            <!-- Text -->
            <div class="md:w-1/2 text-center md:text-left">
                <h2 class="text-4xl font-bold text-gray-800 mb-4">Who We Are</h2>
                <p class="text-gray-700 text-lg mb-6">
                    At GharBagaincha, we are passionate about bringing nature into your home. 
                    We offer a wide variety of indoor plants, gamalas, and home gardening accessories 
                    to make your living spaces fresh, vibrant, and full of life.
                </p>
                <a href="${pageContext.request.contextPath}/user/product"
                   class="px-6 py-3 bg-green-700 text-white rounded-lg hover:bg-black transition">
                   Explore Our Products
                </a>
            </div>

            <!-- Image -->
            <div class="md:w-1/2">
                <img src="${pageContext.request.contextPath}/uploads/product_image/banner_pot.avif" 
                     alt="About Us" 
                     class="rounded-xl shadow-lg w-full h-auto object-cover">
            </div>

        </div>
    </section>

    <!-- MISSION & VISION SECTION -->
    <section class="max-w-7xl mx-auto py-16 px-6">
        <div class="text-center mb-12">
            <h2 class="text-4xl font-bold text-gray-800 mb-4">Our Mission & Vision</h2>
            <p class="text-gray-600 text-lg">We aim to make every home greener and more lively by providing quality indoor plants, beautiful gamalas, and expert guidance for home gardening enthusiasts.</p>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-10">
            <div class="bg-white rounded-xl shadow p-8 text-center">
                <h3 class="text-2xl font-bold text-green-700 mb-4">Our Mission</h3>
                <p class="text-gray-600">To create joyful, healthy, and green living spaces by delivering quality plants, gamalas, and gardening tools to our customers with care and reliability.</p>
            </div>
            <div class="bg-white rounded-xl shadow p-8 text-center">
                <h3 class="text-2xl font-bold text-green-700 mb-4">Our Vision</h3>
                <p class="text-gray-600">To be the leading indoor plant and home gardening provider in Nepal, inspiring more people to bring greenery into their homes.</p>
            </div>
        </div>
    </section>

    <!-- TEAM SECTION -->
    <%-- <section class="bg-green-50 py-16">
        <div class="max-w-7xl mx-auto px-6 text-center">
            <h2 class="text-4xl font-bold text-gray-800 mb-12">Meet Our Team</h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-10">
                <!-- Example Team Member -->
                <div class="bg-white rounded-xl shadow-lg overflow-hidden p-6">
                    <img src="${pageContext.request.contextPath}/assets/images/team1.jpg" 
                         alt="Team Member" class="w-full h-48 object-cover rounded-lg mb-4">
                    <h3 class="text-xl font-bold text-gray-800 mb-1">Manoj Ranabhat</h3>
                    <p class="text-green-700 font-semibold mb-2">Founder & CEO</p>
                    <p class="text-gray-600 text-sm">Passionate about bringing greenery into homes and creating a sustainable environment.</p>
                </div>

                <div class="bg-white rounded-xl shadow-lg overflow-hidden p-6">
                    <img src="${pageContext.request.contextPath}/uploads/product_image/Blue_Sandstone_pot.webp" 
                         alt="Team Member" class="w-full h-48 object-cover rounded-lg mb-4">
                    <h3 class="text-xl font-bold text-gray-800 mb-1">Rohit Shrestha</h3>
                    <p class="text-green-700 font-semibold mb-2">Head of Operations</p>
                    <p class="text-gray-600 text-sm">Ensures smooth operations and delivery of products to our valued customers.</p>
                </div>

                <div class="bg-white rounded-xl shadow-lg overflow-hidden p-6">
                    <img src="${pageContext.request.contextPath}/assets/images/team3.jpg" 
                         alt="Team Member" class="w-full h-48 object-cover rounded-lg mb-4">
                    <h3 class="text-xl font-bold text-gray-800 mb-1">Sadip Shrestha</h3>
                    <p class="text-green-700 font-semibold mb-2">Plant Specialist</p>
                    <p class="text-gray-600 text-sm">Provides expert advice on plant care and indoor gardening.</p>
                </div>

                <div class="bg-white rounded-xl shadow-lg overflow-hidden p-6">
                    <img src="${pageContext.request.contextPath}/assets/images/team4.jpg" 
                         alt="Team Member" class="w-full h-48 object-cover rounded-lg mb-4">
                    <h3 class="text-xl font-bold text-gray-800 mb-1">Bikash Manandhar</h3>
                    <p class="text-green-700 font-semibold mb-2">Customer Support</p>
                    <p class="text-gray-600 text-sm">Helps customers choose the right products and resolves queries efficiently.</p>
                </div>
            </div>
        </div>
    </section> --%>

    <!-- CALL TO ACTION SECTION -->
    <section class="bg-green-700 py-16">
        <div class="max-w-7xl mx-auto px-6 text-center text-white">
            <h2 class="text-4xl font-bold mb-6">Ready to Green Your Home?</h2>
            <p class="text-lg mb-8">Browse our collection and bring beautiful indoor plants and gamalas to your home today!</p>
            <a href="${pageContext.request.contextPath}/user/product"
               class="px-8 py-3 bg-white text-green-700 rounded-lg font-semibold hover:bg-black hover:text-white transition">
               Explore Products
            </a>
        </div>
    </section>

    <!-- Footer -->
    <%@ include file="footer.jsp" %>

</body>
</html>
