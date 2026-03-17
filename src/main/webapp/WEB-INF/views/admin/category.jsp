<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Manage Categories</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans">

    
	<%@ include file="aside.jsp"%>
	<div class="max-w-7xl mx-auto py-10 px-6">

        <div class="flex justify-between items-center mb-6">
            <h2 class="text-2xl font-bold text-gray-800">Category Management</h2>
            <a href="${pageContext.request.contextPath}/admin/category/add"
               class="bg-green-700 text-white px-4 py-2 rounded-lg hover:bg-black transition">
                Add New Category
            </a>
        </div>

        <div class="shadow-lg rounded-lg overflow-x-auto">
    <table class="w-full border border-gray-200 border-collapse min-w-full">
        <thead>
            <tr class="bg-gray-100 border-b border-gray-200">
                <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r border-gray-200 w-[60px]">ID</th>
                <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r border-gray-200 min-w-[150px]">Name</th>
                <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r border-gray-200 min-w-[250px]">Description</th>
               <!--  <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r border-gray-200 w-[100px]">Parent</th> -->
                <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase border-r border-gray-200 w-[90px]">Edit</th>
                <th class="py-4 px-6 text-left text-gray-600 font-bold uppercase w-[90px]">Delete</th>
            </tr>
        </thead>
        <tbody class="bg-white">
            <c:forEach items="${category_list}" var="category">
                <tr class="hover:bg-gray-50 transition">
                    <td class="py-4 px-6 border-b border-r border-gray-200">${category.id}</td>
                    <td class="py-4 px-6 border-b border-r border-gray-200 truncate">${category.name}</td>
                    <td class="py-4 px-6 border-b border-r border-gray-200">${category.description}</td>
                   <%--  <td class="py-4 px-6 border-b border-r border-gray-200">${category.parentCat}</td> --%>
                    <td class="py-4 px-6 border-b border-r border-gray-200">
                        <a href="${pageContext.request.contextPath}/admin/category/edit/${category.id}">
                            <span class="bg-green-500 text-white py-2 px-3 rounded-md block text-center min-w-[80px]">Edit</span>
                        </a>
                    </td>
                    <td class="py-4 px-6 border-b border-gray-200">
                        <a href="${pageContext.request.contextPath}/admin/category/delete/${category.id}"
                           onclick="return confirm('Are you sure you want to delete this category?');">
                           <span class="bg-red-500 text-white py-2 px-3 rounded-md block text-center min-w-[80px]">Delete</span>
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>



</body>
</html>
