<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Edit Category</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans">

    <%@ include file="header.jsp"%>

    <div class="max-w-md mx-auto mt-10 p-6 bg-white border rounded-lg shadow-lg">
        <h2 class="text-2xl font-bold mb-6">Edit Category</h2>

        <form action="${pageContext.request.contextPath}/admin/category/update" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
            <input type="hidden" name="id" value="${edit_cat.id}" />

            <label class="block text-gray-700 mb-2">Name</label>
            <input type="text" name="name" value="${edit_cat.name}" class="w-full p-2 border rounded mb-4" required />

            <label class="block text-gray-700 mb-2">Description</label>
            <textarea name="description" class="w-full p-2 border rounded mb-4" rows="4">${edit_cat.description}</textarea>

            <label class="block text-gray-700 mb-2">Parent Category</label>
            <select name="parentCat" class="w-full p-2 border rounded mb-4">
                <option value="0">Main Category</option>
                <c:forEach items="${category_list}" var="cat">
                    <option value="${cat.id}" <c:if test="${cat.id eq edit_cat.parentCat}">selected</c:if>>${cat.name}</option>
                </c:forEach>
            </select>

            <button type="submit" class="bg-green-700 text-white px-4 py-2 rounded hover:bg-black transition">
                Update Category
            </button>
        </form>
    </div>

</body>
</html>
