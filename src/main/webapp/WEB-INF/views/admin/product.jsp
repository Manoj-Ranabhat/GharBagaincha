<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Manage Products</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans">

<%@ include file="aside.jsp"%>

<div class="max-w-full mx-4 md:mx-10 py-10">
    <div class="flex justify-between items-center mb-6">
        <h2 class="text-2xl font-bold text-gray-800">Product Management</h2>
        <a href="${pageContext.request.contextPath}/admin/product/add"
           class="bg-green-700 text-white px-4 py-2 rounded-lg hover:bg-black transition">
           Add New Product
        </a>
    </div>

    <div class="shadow-lg rounded-lg overflow-x-auto">
        <table class="w-full border border-gray-200 border-collapse min-w-full">
            <thead>
                <tr class="bg-gray-100 border-b border-gray-200">
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 w-[60px]">ID</th>
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 min-w-[150px]">Name</th>
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 w-[100px]">Price</th>
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 w-[100px]">Discount</th>
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 min-w-[120px]">Image</th>
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 min-w-[120px]">Added Date</th>
                    
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 min-w-[150px]">Category</th>
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 w-[100px]">Quantity</th>
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 min-w-[200px]">Description</th>
                    <th class="py-4 px-6 text-left font-bold uppercase border-r border-gray-200 w-[90px]">Edit</th>
                    <th class="py-4 px-6 text-left font-bold uppercase w-[90px]">Delete</th>
                </tr>
            </thead>
            <tbody class="bg-white">
                <c:forEach items="${product_list}" var="product">
                    <tr class="hover:bg-gray-50 transition">
                        <td class="py-4 px-6 border-b border-r border-gray-200">${product.id}</td>
                        <td class="py-4 px-6 border-b border-r border-gray-200 truncate">${product.name}</td>
                        <td class="py-4 px-6 border-b border-r border-gray-200">${product.price}</td>
                        <td class="py-4 px-6 border-b border-r border-gray-200">${product.discount}</td>
                        <td class="py-4 px-6 border-b border-r border-gray-200">
                            <img src="${pageContext.request.contextPath}/product_image/${product.imageName}" class="h-20 w-auto" alt="image">
                        </td>
                        <td class="py-4 px-6 border-b border-r border-gray-200">${product.addedDate}</td>
                       
                        <td class="py-4 px-6 border-b border-r border-gray-200">${product.category.name}</td>
                        <td class="py-4 px-6 border-b border-r border-gray-200">${product.quantity}</td>
                        <td class="py-4 px-6 border-b border-r border-gray-200">${product.description}</td>
                        <td class="py-4 px-6 border-b border-r border-gray-200">
                            <a href="${pageContext.request.contextPath}/admin/product/edit/${product.id}">
                                <span class="bg-green-500 text-white py-2 px-3 rounded-md block text-center min-w-[80px]">Edit</span>
                            </a>
                        </td>
                        <td class="py-4 px-6 border-b border-gray-200">
                            <a href="${pageContext.request.contextPath}/admin/product/delete/${product.id}" onclick="return confirm('Are you sure you want to delete this product?');">
                                <span class="bg-red-500 text-white py-2 px-3 rounded-md block text-center min-w-[80px]">Delete</span>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
