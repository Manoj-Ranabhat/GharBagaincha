<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Product</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body>

<div class="max-w-md mx-auto mt-10 bg-white shadow-lg rounded-lg overflow-hidden">
    <div class="text-2xl py-4 px-6 bg-gray-900 text-white text-center font-bold uppercase">
        Edit Product
    </div>

    <form class="py-4 px-6" action="${pageContext.request.contextPath}/admin/product/update" method="POST" enctype="multipart/form-data">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
        <input type="hidden" name="id" value="${edit_product.id}" />

        <!-- Product Name -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="name">Product Name</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="name" type="text" name="name" value="${edit_product.name}">
        </div>

        <!-- Price -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="price">Price</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="price" type="text" name="price" value="${edit_product.price}">
        </div>

        <!-- Quantity -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="quantity">Quantity</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="quantity" type="text" name="quantity" value="${edit_product.quantity}">
        </div>

        <!-- Discount -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="discount">Discount</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="discount" type="text" name="discount" value="${edit_product.discount}">
        </div>

        <!-- Added Date -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="addedDate">Added Date</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="addedDate" type="date" name="addedDate" value="${edit_product.addedDate}">
        </div>

        <!-- Image -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="image">Image</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="image" type="file" name="image">
            <c:if test="${edit_product.imageName != null}">
                <div class="mt-2">
                    Current Image:
                    <img src="${pageContext.request.contextPath}/product_image/${edit_product.imageName}" height="100px" alt="Current Image">
                </div>
            </c:if>
        </div>

        <!-- Tags -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="tags">Tags</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="tags" type="text" name="tags" value="${edit_product.tags}">
        </div>

        <!-- Category -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="category">Category</label>
            <select class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="category" name="category.id">
                <option value="">Select Category</option>
                <c:forEach items="${category_list}" var="cat">
                    <option value="${cat.id}" <c:if test="${edit_product.category.id == cat.id}">selected</c:if>>${cat.name}</option>
                </c:forEach>
            </select>
        </div>

        <!-- Description -->
        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="description">Description</label>
            <textarea class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" id="description" name="description" rows="4">${edit_product.description}</textarea>
        </div>

        <div class="flex items-center justify-center mb-4">
            <button class="bg-gray-900 text-white py-2 px-4 rounded hover:bg-gray-800" type="submit">Update Product</button>
        </div>
    </form>
</div>

</body>
</html>
