<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Home - GharBagaincha</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

	<%@ include file="menu.jsp"%>

	<!-- HERO SECTION -->
	<section class="bg-green-700 shadow-sm">
		<div class="max-w-7xl mx-auto text-center py-12 px-4">
			<h1 class="text-5xl font-bold text-black mb-4">
				Welcome to <span class="text-white">GharBagaincha</span>
			</h1>
			<p class="text-white text-lg mb-8">Beautiful Gamala & Indoor
				Plants for Home</p>

			<a href="${pageContext.request.contextPath}/user/product"
				class="px-8 py-3 bg-white text-green-700 rounded-lg hover:bg-black hover:text-white transition">
				Explore Products </a>
		</div>
	</section>

	<!-- CATEGORY GRID SECTION -->
	<section class="max-w-7xl mx-auto py-14 px-6">
		<h2 class="text-3xl font-semibold text-gray-800 mb-8">Shop by
			Categories</h2>

		<div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-8">
			<c:forEach var="cat" items="${categories}">

				<!-- Decide category image (NOT FROM DB) -->
				<c:set var="img" value="" />

				<c:choose>
					<c:when test="${cat.name == 'Plastic Pots'}">
						<c:set var="img" value="matt_black_plastic_pot.webp" />
					</c:when>

					<c:when test="${cat.name == 'Terracotta / Clay Pots'}">
						<c:set var="img" value="Clay_pots.avif" />
					</c:when>

					<c:when test="${cat.name == 'Ceramic Pots'}">
						<c:set var="img" value="Ceramic_sunflower_pot.webp" />
					</c:when>

					<c:when test="${cat.name == 'Fiber / Fiberglass Pots'}">
						<c:set var="img" value="Grey_Sandstone_pot.webp" />
					</c:when>

					<c:otherwise>
						<c:set var="img" value="default.jpg" />
					</c:otherwise>
				</c:choose>

				<!-- CATEGORY CARD -->
				<a
					href="${pageContext.request.contextPath}/user/product?category_id=${cat.id}"
					class="block bg-white rounded-xl shadow hover:shadow-lg transition p-6 text-center">

					<!-- FIXED PATH TO UPLOADS FOLDER --> <img
					src="${pageContext.request.contextPath}/uploads/product_image/${img}"
					alt="${cat.name}" class="w-full h-32 object-cover rounded-md mb-4">


					<h3 class="text-xl font-semibold text-gray-800">${cat.name}</h3>
					<p class="text-gray-500 text-sm mt-2">${cat.description}</p>
				</a>

			</c:forEach>
		</div>
	</section>
	<!-- ABOUT PREVIEW SECTION -->
	<section class="bg-green-50 py-16">
		<div
			class="max-w-7xl mx-auto px-6 flex flex-col md:flex-row items-center gap-8">

			<!-- Text -->
			<div class="md:w-1/2 text-center md:text-left">
				<h2 class="text-4xl font-bold text-gray-800 mb-4">About
					GharBagaincha</h2>
				<p class="text-gray-700 text-lg mb-6">We bring fresh greenery,
					beautiful indoor plants, and stylish gamalas to brighten your home
					and create a peaceful living space.</p>
				<a href="${pageContext.request.contextPath}/user/about"
					class="px-6 py-3 bg-green-700 text-white rounded-lg hover:bg-black transition">
					Read More </a>
			</div>

			<!-- Image -->
			<div class="md:w-1/2">
				<img
					src="${pageContext.request.contextPath}/uploads/product_image/banner_pot.avif"
					alt="About Us"
					class="rounded-xl shadow-lg w-full h-auto object-cover">
			</div>

		</div>
	</section>

<!-- CONTACT PREVIEW SECTION WITH IMAGE -->
<section class="relative bg-gray-800">
    <!-- Background Image -->
    <div class="absolute inset-0">
        <img src="${pageContext.request.contextPath}/uploads/product_image/banner_pot.avif" 
             alt="Contact Background" 
             class="w-full h-full object-cover">
        <!-- Optional: Overlay for darker effect -->
        <div class="absolute inset-0 bg-green-900 bg-opacity-70"></div>
    </div>

    <!-- Content -->
    <div class="relative max-w-7xl mx-auto px-6 text-center py-20 text-white">
        <h2 class="text-4xl md:text-5xl font-bold mb-4">Get in Touch</h2>
        <p class="text-lg md:text-xl mb-8">
            Have any questions, suggestions, or want to know more about our products? 
            Our team is here to help. Reach out and we’ll get back to you promptly.
        </p>
        <a href="${pageContext.request.contextPath}/user/contact"
           class="inline-block px-10 py-4 bg-white text-green-700 font-semibold text-lg rounded-lg hover:bg-black hover:text-white transition">
           Contact Us
        </a>
    </div>
</section>



	<!-- FOOTER -->
	<%@ include file="footer.jsp"%>
</body>
</html>
