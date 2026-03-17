<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

	<!-- Sidebar -->
	<aside class="bg-white shadow-lg fixed inset-y-0 left-0 w-64 z-50">
		<div class="p-4 border-b flex items-center justify-between">
			<h1 class="text-xl font-bold text-green-600">Admin Dashboard</h1>
		</div>
		<nav class="py-4">
			<ul class="space-y-2">
				<li><a href="${pageContext.request.contextPath}/admin/home"
					class="flex items-center space-x-3 px-4 py-2 hover:bg-gray-100 rounded-lg transition-colors">
						<span class="text-gray-700 font-medium">Dashboard</span>
				</a></li>
				<li><a
					href="${pageContext.request.contextPath}/admin/product/add"
					class="flex items-center space-x-3 px-4 py-2 hover:bg-gray-100 rounded-lg transition-colors">
						<span class="text-gray-700 font-medium">Add Products</span>
				</a></li>
				<li><a
					href="${pageContext.request.contextPath}/admin/product/show"
					class="flex items-center space-x-3 px-4 py-2 hover:bg-gray-100 rounded-lg transition-colors">
						<span class="text-gray-700 font-medium">Manage Products</span>
				</a></li>
				<li><a href="${pageContext.request.contextPath}/admin/category"
					class="flex items-center space-x-3 px-4 py-2 hover:bg-gray-100 rounded-lg transition-colors">
						<span class="text-gray-700 font-medium">Manage Category</span>
				</a></li>
				<li><a href="${pageContext.request.contextPath}/admin/orders"
					class="flex items-center space-x-3 px-4 py-2 hover:bg-gray-100 rounded-lg transition-colors">
						<span class="text-gray-700 font-medium">Orders</span>
				</a></li>

			</ul>
		</nav>
	</aside>

	<!-- Main Content Wrapper -->
	<div class="ml-64 p-6">