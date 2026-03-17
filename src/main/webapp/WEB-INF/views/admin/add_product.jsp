<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Product</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body>
	<%@ include file="aside.jsp"%>
<div class="max-w-md mx-auto mt-10 bg-white shadow-lg rounded-lg overflow-hidden">
    <div class="text-2xl py-4 px-6 bg-gray-900 text-white text-center font-bold uppercase">
        Add New Product
    </div>

    <form class="py-4 px-6" action="${pageContext.request.contextPath}/admin/product/save" method="POST" enctype="multipart/form-data">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

        <!-- Product Name -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="name">Product Name</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="name" type="text" name="name" placeholder="Enter product name">
        </div>

        <!-- Price -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="price">Price</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="price" type="text" name="price" placeholder="Enter price">
        </div>

        <!-- Quantity -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="quantity">Quantity</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="quantity" type="text" name="quantity" placeholder="Enter quantity">
        </div>

        <!-- Discount -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="discount">Discount</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="discount" type="text" name="discount" placeholder="Enter discount">
        </div>

        <!-- Added Date -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="addedDate">Added Date</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="addedDate" type="date" name="addedDate" value="<%=java.time.LocalDate.now()%>">
        </div>

        <!-- Image -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="image">Image</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="image" type="file" name="image">
        </div>

        <!-- Tags -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="tags">Tags</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="tags" type="text" name="tags" placeholder="Enter tags">
        </div>

        <!-- Category -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="category">Category</label>
            <select class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="category" name="category.id">
                <option value="">Select Category</option>
                <c:forEach items="${category_list}" var="cat">
                    <option value="${cat.id}">${cat.name}</option>
                </c:forEach>
            </select>
        </div>

        <!-- Description -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="description">Description</label>
            <textarea class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="description" name="description" rows="4" placeholder="Enter description"></textarea>
        </div>

        <div class="flex items-center justify-center mb-4">
            <button class="bg-gray-900 text-white py-2 px-4 rounded hover:bg-gray-800" type="submit">Add Product</button>
        </div>
    </form>
</div>

</body>
</html>
