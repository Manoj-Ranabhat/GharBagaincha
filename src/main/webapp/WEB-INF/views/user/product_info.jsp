<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>${product.name} - GharBagaincha</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen flex flex-col">

<!-- Navbar -->
<%@ include file="menu.jsp" %>

<!-- Flash Message -->
<c:if test="${not empty successMessage}">
    <div id="flashMessage" class="max-w-7xl mx-auto my-4 px-4 py-3 bg-green-200 text-green-800 rounded-lg shadow text-center font-semibold">
        ${successMessage}
    </div>
    <script>
        // Hide flash message after 3 seconds
        setTimeout(function() {
            var flash = document.getElementById('flashMessage');
            if(flash) flash.style.display = 'none';
        }, 3000);
    </script>
</c:if>

<!-- Main content -->
<section class="flex-1 max-w-7xl mx-auto py-12 px-6 relative md:flex md:items-start md:gap-10">

    <!-- Product Image -->
    <div class="md:w-1/2">
        <img src="${pageContext.request.contextPath}/uploads/product_image/${product.imageName}"
             alt="${product.name}"
             class="w-full h-full object-cover mr-[40px] border-2 ">
    </div>

    <!-- Product Details -->
    <div class="mt-6 md:mt-0 md:w-1/2 md:-ml-2">
        <h1 class="text-4xl font-bold text-gray-800 mb-4">${product.name}</h1>

        <!-- PRICE & DISCOUNT -->
        <c:choose>
            <c:when test="${product.discount > 0}">
                <p class="text-gray-500 line-through text-3xl">Rs. ${product.price}</p>
                <p class="text-green-700 text-3xl font-semibold mb-1">
                    Rs. ${product.price - (product.price * product.discount / 100)}
                </p>
                <p class="text-red-600 text-sm mb-3">${product.discount}% OFF</p>
            </c:when>
            <c:otherwise>
                <p class="text-green-700 text-3xl font-semibold mb-3">Rs. ${product.price}</p>
            </c:otherwise>
        </c:choose>

        <!-- CATEGORY -->
        <p class="text-gray-600 mb-2"><strong>Category:</strong> ${product.category.name}</p>

        <!-- STOCK -->
        <p class="text-gray-600 mb-2">
            <strong>Available Quantity:</strong>
            <c:choose>
                <c:when test="${product.quantity > 0}">
                    ${product.quantity}
                </c:when>
                <c:otherwise>
                    <span class="text-red-600 font-semibold">Out of Stock</span>
                </c:otherwise>
            </c:choose>
        </p>

        <!-- DESCRIPTION -->
        <p class="text-gray-700 mt-4 leading-relaxed">${product.description}</p>

        <!-- ADD TO CART -->
        <c:if test="${product.quantity > 0}">
            <form action="${pageContext.request.contextPath}/user/cart/add"
                  method="post" class="mt-6 flex flex-col sm:flex-row sm:items-center gap-4">
                <input type="hidden" name="productId" value="${product.id}" />
                <input type="number"
                       name="quantity"
                       value="1"
                       min="1"
                       max="${product.quantity}"
                       class="w-24 px-3 py-2 border rounded-lg focus:ring-2 focus:ring-green-700">
                <button type="submit"
                        class="px-6 py-3 bg-green-700 text-white rounded-lg hover:bg-black transition">
                    Add to Cart
                </button>
                <a href="${pageContext.request.contextPath}/user/product"
                   class="px-6 py-3 border border-gray-400 rounded-lg hover:bg-gray-200 transition">
                    Back to Products
                </a>
            </form>
        </c:if>

        <c:if test="${product.quantity == 0}">
            <p class="mt-4 text-red-600 font-semibold text-lg">
                This product is currently out of stock.
            </p>
        </c:if>
    </div>

</section>

<!-- Footer -->
<%@ include file="footer.jsp"%>

</body>
</html>
