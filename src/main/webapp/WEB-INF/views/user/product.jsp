<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>GharBagaincha - Products</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 font-sans">

    <!-- Navbar -->
    <%@ include file="menu.jsp"%>

    <!-- Hero Header -->
    <section class="bg-green-700 text-white py-16 shadow-md">
        <div class="max-w-7xl mx-auto text-center px-5">
            <h1 class="text-5xl md:text-6xl font-extrabold mb-4 tracking-wide">Our Products</h1>
            <p class="text-lg md:text-xl text-green-200">Explore our curated collection of Gamala, Plants & Gardening Essentials.</p>
        </div>
    </section>

    <!-- Search Form & Category Filter -->
    <section class="max-w-7xl mx-auto py-10 px-6">
        <form action="${pageContext.request.contextPath}/user/product" method="get" class="flex flex-col md:flex-row justify-center items-center gap-4 mb-12">
            
            <input type="text" name="search" placeholder="Search products..." 
                   value="${param.search}" 
                   class="px-4 py-2 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-green-700 w-full md:w-1/2">

            <select name="category_id" 
                    class="px-4 py-2 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-green-700 w-full md:w-1/4">
                <option value="">All Categories</option>
                <c:forEach items="${category_list}" var="cat">
                    <c:set var="catIdStr" value="${cat.id}" />
                    <option value="${cat.id}" <c:if test="${param.category_id != null && param.category_id == catIdStr}">selected</c:if>>${cat.name}</option>
                </c:forEach>
            </select>

            <button type="submit" class="px-6 py-2 bg-green-700 text-white rounded-lg hover:bg-black transition w-full md:w-auto">
                Search
            </button>
        </form>

        <!-- Products Grid -->
        <div class="text-center mb-8">
            <h2 class="text-3xl font-semibold text-gray-800">All Products</h2>
        </div>

        <c:choose>
            <c:when test="${not empty products}">
                <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-8">
                    <c:forEach items="${products}" var="product">
                        <div class="bg-white rounded-xl shadow hover:shadow-lg transition p-4 text-center">
                            <a href="${pageContext.request.contextPath}/user/product/${product.id}">
                                <img src="${pageContext.request.contextPath}/uploads/product_image/${product.imageName}"
                                     alt="${product.name}"
                                     class="w-full h-32 md:h-40 object-cover rounded-md mb-4 cursor-pointer hover:opacity-90 transition" />
                            </a>

                            <h3 class="text-xl font-semibold text-gray-800 mb-1">${product.name}</h3>
                            <p class="text-green-700 font-bold text-lg mb-1">Rs. ${product.price}</p>
                            <p class="text-gray-500 text-sm mb-4">${product.category.name}</p>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center py-20 text-gray-500 text-xl">
                    No products found matching your search or category.
                </div>
            </c:otherwise>
        </c:choose>
    </section>

    <!-- Footer -->
    <%@ include file="footer.jsp"%>

</body>
</html>