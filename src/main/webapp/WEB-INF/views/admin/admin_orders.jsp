<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<title>Orders</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>



<body class="bg-gray-100 font-sans">

    <%@ include file="aside.jsp"%>

    <!-- CONTENT WRAPPER -->
    <div class="ml-16 py-10 px-4">

        <!-- HEADER -->
        <h2 class="text-2xl font-bold text-gray-800 mb-4">
            Order Management
        </h2>

        <!-- TABLE CONTAINER -->
        <div class="shadow-lg rounded-lg overflow-x-auto bg-white">
            <table class="w-full border border-gray-200 border-collapse min-w-full">
                <thead>
                    <tr class="bg-gray-100 border-b border-gray-200">
                        <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r w-[80px]">Order ID</th>
                        <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r w-[100px]">User ID</th>
                        <!-- <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r w-[100px]">Product ID</th> -->
                        
                        <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r w-[120px]">Status</th>
                        <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r min-w-[200px]">Transaction_UID</th>
                        <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r w-[120px]">Total</th>
                        <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase w-[160px]">Date</th>
                   
                    </tr>
                </thead>
                <tbody class="bg-white">
                    <c:forEach var="order" items="${orders}">
                        <tr class="hover:bg-gray-50 transition">
                            <td class="py-4 px-6 border-b border-r border-gray-200">${order.id}</td>
                            <td class="py-4 px-6 border-b border-r border-gray-200">${order.user.id}</td>

                            
                            <td class="py-4 px-6 border-b border-r border-gray-200">
                                <c:choose>
                                    <c:when test="${order.status == 'PAID'}">
                                        <span class="bg-green-500 text-white px-3 py-1 rounded-full text-sm font-semibold">PAID</span>
                                    </c:when>
                                    <c:when test="${order.status == 'PENDING'}">
                                        <span class="bg-yellow-500 text-white px-3 py-1 rounded-full text-sm font-semibold">PENDING</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="bg-red-500 text-white px-3 py-1 rounded-full text-sm font-semibold">FAILED</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="py-4 px-6 border-b border-r border-gray-200 truncate">${order.transactionUuid}</td>
                             <td class="py-4 px-6 border-b border-r border-gray-200">Rs. ${order.totalAmount}</td>
                            <td class="py-4 px-6 border-b border-gray-200">${order.orderDate}</td>
                           
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

    </div>
</body>




</html>
