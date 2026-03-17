<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html class="h-full">
<head>
    <meta charset="UTF-8">
    <title>GharBagaincha - My Orders</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans flex flex-col min-h-screen">

    <!-- Navbar -->
    <%@ include file="menu.jsp" %>

    <!-- Page Header -->
    <section class="bg-green-700 text-white py-12 shadow-md">
        <div class="max-w-7xl mx-auto px-5 text-center">
            <h1 class="text-4xl md:text-5xl font-bold mb-2">My Orders</h1>
            <p class="text-green-200 text-lg">Check the status of your orders below.</p>
        </div>
    </section>

    <!-- Orders Section -->
<section class="mx-auto py-16 px-6 flex-1" style="width: 90%;">
        <c:choose>
            <c:when test="${not empty orders}">
                <table class="w-full bg-white rounded-lg shadow-md border border-gray-200">
                    <thead class="bg-green-700 text-white">
                        <tr>
                            <th class="py-2 px-4 text-left">Order ID</th>
                            <th class="py-2 px-4 text-left">Status</th>
                            <th class="py-2 px-4 text-left">Total Amount</th>
                            <th class="py-2 px-4 text-left">View Details</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr class="border-b hover:bg-gray-100 transition">
                                <td class="py-2 px-4">${order.id}</td>
                                <td class="py-2 px-4">${order.status}</td>
                                <td class="py-2 px-4">Rs. ${order.totalAmount}</td>
                                <td class="py-2 px-4">
                                    <a href="${pageContext.request.contextPath}/user/order/view/${order.id}" 
                                       class="px-3 py-1 bg-green-700 text-white rounded hover:bg-black transition">
                                        View
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="text-center py-16 text-gray-500 text-lg">
                    You have not placed any orders yet.
                </div>
            </c:otherwise>
        </c:choose>

        <div class="mt-8 text-center">
            <a href="${pageContext.request.contextPath}/user/home" 
               class="px-6 py-2 bg-green-700 text-white rounded hover:bg-black transition">
                Go to Home
            </a>
        </div>
    </section>

    <!-- Footer -->
    <footer class="mt-auto">
        <%@ include file="footer.jsp" %>
    </footer>

</body>
</html>