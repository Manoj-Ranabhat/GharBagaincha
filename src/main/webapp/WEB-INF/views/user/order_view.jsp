<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans min-h-screen">

<div class="max-w-5xl mx-auto p-6">

    <!-- Page Title -->
    <h1 class="text-2xl font-bold text-gray-800 mb-4">Order Details</h1>

    <!-- Order Info -->
    <div class="bg-white shadow rounded-lg p-4 mb-6">
        <p><span class="font-semibold">Order ID:</span> ${order.id}</p>
        <p><span class="font-semibold">Status:</span> 
            <c:choose>
                <c:when test="${order.status == 'PAID'}">
                    <span class="bg-green-500 text-white px-2 py-1 rounded">PAID</span>
                </c:when>
                <c:when test="${order.status == 'PENDING'}">
                    <span class="bg-yellow-500 text-white px-2 py-1 rounded">PENDING</span>
                </c:when>
                <c:otherwise>
                    <span class="bg-red-500 text-white px-2 py-1 rounded">FAILED</span>
                </c:otherwise>
            </c:choose>
        </p>
        <p><span class="font-semibold">Total Amount:</span> Rs. ${order.totalAmount}</p>
    </div>

    <!-- Order Items Table -->
    <div class="bg-white shadow rounded-lg overflow-x-auto">
        <table class="min-w-full border-collapse">
            <thead>
                <tr class="bg-gray-100 text-left">
                    <th class="py-3 px-4 border-b">Product</th>
                    <th class="py-3 px-4 border-b">Quantity</th>
                    <th class="py-3 px-4 border-b">Price</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${orderItems}">
                    <tr class="hover:bg-gray-50">
                        <td class="py-2 px-4 border-b">${item.product.name}</td>
                        <td class="py-2 px-4 border-b">${item.quantity}</td>
                        <td class="py-2 px-4 border-b">Rs. ${item.price}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Back Button -->
    <div class="mt-4">
        <a href="${pageContext.request.contextPath}/user/orders" 
           class="inline-block bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600">
            &larr; Back to My Orders
        </a>
    </div>

</div>

</body>
</html>