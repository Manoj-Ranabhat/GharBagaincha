<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script src="https://cdn.tailwindcss.com"></script>
<script defer
	src="https://cdn.jsdelivr.net/npm/alpinejs@3.x.x/dist/cdn.min.js"></script>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>GharBagaincha Admin Dashboard</title>
</head>

<body class="bg-gray-100 font-sans min-h-screen">

	<div x-data="{ activeSection: 'dashboard' }" class="flex min-h-screen">

		<!-- Sidebar -->
		<%@ include file="aside.jsp"%>

		<!-- Main Content -->
		<main class="flex-1 p-6 md:p-8 overflow-y-auto">

			<!-- Welcome Message -->
			<div class="mb-6">
				<h1 class="text-2xl md:text-3xl font-bold text-gray-800">
					Welcome to Admin Dashboard</h1>
				<p class="text-gray-600 mt-1">Manage your users, products, and
					orders efficiently.</p>
			</div>

			<!-- Dashboard Cards -->
			<div class="grid grid-cols-1 sm:grid-cols-2 gap-6 mb-8">

				<!-- Total Users -->
				<div @click="activeSection='users'"
					:class="{'border-2 border-blue-500': activeSection==='users'}"
					class="cursor-pointer bg-white p-6 rounded-lg shadow hover:shadow-lg transition">
					<h2 class="text-lg font-semibold text-gray-700">Total Users</h2>
					<p class="text-3xl font-bold text-green-600 mt-2">${totalUsers}</p>
				</div>

				<!-- Total Products -->
				<div @click="activeSection='products'"
					:class="{'border-2 border-blue-500': activeSection==='products'}"
					class="cursor-pointer bg-white p-6 rounded-lg shadow hover:shadow-lg transition">
					<h2 class="text-lg font-semibold text-gray-700">Total Products</h2>
					<p class="text-3xl font-bold text-yellow-600 mt-2">${totalProducts}</p>
				</div>

			</div>

			<!-- USERS TABLE -->
			<div x-show="activeSection==='users'" class="space-y-4">
				<h2 class="text-xl font-bold text-gray-800 mb-4">User List</h2>
				<div class="shadow-lg rounded-lg overflow-x-auto bg-white">
					<table
						class="w-full border border-gray-200 border-collapse min-w-full">
						<thead>
							<tr class="bg-gray-100 border-b border-gray-200">
								<th class="py-4 px-6 text-left font-bold border-r">ID</th>

								<th class="py-4 px-6 text-left font-bold border-r">Full
									Name</th>
								<th class="py-4 px-6 text-left font-bold border-r">Email</th>
								<th class="py-4 px-6 text-left font-bold border-r">Phone</th>
								<th class="py-4 px-6 text-left font-bold border-r">Action</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="user" items="${users}">
								<tr class="hover:bg-gray-50">
									<td class="py-2 px-4 border-b border-r">${user.id}</td>

									<td class="py-2 px-4 border-b border-r">${user.firstName}
										${user.lastName}</td>
									<td class="py-2 px-4 border-b border-r">${user.email}</td>
									<td class="py-2 px-4 border-b border-r">${user.phone}</td>
									<td class="py-2 px-4 border-b border-r">
										<form
											action="${pageContext.request.contextPath}/admin/deleteUser/${user.id}"
											method="post"
											onsubmit="return confirm('Are you sure you want to delete this user?');">
											<button type="submit"
												class="bg-red-500 text-white px-3 py-1 rounded hover:bg-red-600">
												Delete</button>
										</form>
									</td>

								</tr>
							</c:forEach>
						</tbody>

					</table>
				</div>
			</div>

			<!-- PRODUCTS TABLE -->
			<div x-show="activeSection==='products'" class="space-y-4">
				<h2 class="text-xl font-bold text-gray-800 mb-4">Product List</h2>
				<div class="shadow-lg rounded-lg overflow-x-auto bg-white">
					<table
						class="w-full border border-gray-200 border-collapse min-w-full">
						<thead>
							<tr class="bg-gray-100 border-b border-gray-200">
								<th class="py-4 px-6 text-left font-bold border-r">ID</th>
								<th class="py-4 px-6 text-left font-bold border-r">Name</th>
								<th class="py-4 px-6 text-left font-bold border-r">Price</th>
								<th class="py-4 px-6 text-left font-bold border-r">Discount</th>
								<th class="py-4 px-6 text-left font-bold border-r">Image</th>
								<th class="py-4 px-6 text-left font-bold border-r">Added
									Date</th>
								<th class="py-4 px-6 text-left font-bold border-r">Category</th>
								<th class="py-4 px-6 text-left font-bold border-r">Quantity</th>


							</tr>
						</thead>
						<tbody>
							<c:forEach items="${product_list}" var="product">
								<tr class="hover:bg-gray-50 transition">
									<td class="py-4 px-6 border-b border-r border-gray-200">${product.id}</td>
									<td
										class="py-4 px-6 border-b border-r border-gray-200 truncate">${product.name}</td>
									<td class="py-4 px-6 border-b border-r border-gray-200">Rs.
										${product.price}</td>
									<td class="py-4 px-6 border-b border-r border-gray-200">${product.discount}</td>
									<td class="py-4 px-6 border-b border-r border-gray-200"><img
										src="${pageContext.request.contextPath}/product_image/${product.imageName}"
										class="h-20 w-auto" alt="image"></td>
									<td class="py-4 px-6 border-b border-r border-gray-200">${product.addedDate}</td>
									<td class="py-4 px-6 border-b border-r border-gray-200">${product.category.name}</td>
									<td class="py-4 px-6 border-b border-r border-gray-200">${product.quantity}</td>



								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</div>


			<!-- ORDERS TABLE -->
			<div x-show="activeSection==='orders'" class="space-y-4">
				<h2 class="text-xl font-bold text-gray-800 mb-4">Orders List</h2>
				<div class="shadow-lg rounded-lg overflow-x-auto bg-white">
					<table
						class="w-full border border-gray-200 border-collapse min-w-full">
						<thead>
							<tr class="bg-gray-100 border-b border-gray-200">
								<th class="py-4 px-6 text-left font-bold border-r">Order ID</th>
								<th class="py-4 px-6 text-left font-bold border-r">User</th>
								<th class="py-4 px-6 text-left font-bold border-r">Total
									Amount</th>
								<th class="py-4 px-6 text-left font-bold border-r">Status</th>
								<th class="py-4 px-6 text-left font-bold border-r">Transaction
									UID</th>
								<th class="py-4 px-6 text-left font-bold">Date</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="order" items="${orders}">
								<tr class="hover:bg-gray-50">
									<td class="py-2 px-4 border-b border-r">${order.id}</td>
									<td class="py-2 px-4 border-b border-r">${order.user.name}</td>
									<td class="py-2 px-4 border-b border-r">Rs.
										${order.totalAmount}</td>
									<td class="py-2 px-4 border-b border-r"><c:choose>
											<c:when test="${order.status=='PAID'}">
												<span
													class="bg-green-500 text-white px-3 py-1 rounded-full text-sm font-semibold">PAID</span>
											</c:when>
											<c:when test="${order.status=='PENDING'}">
												<span
													class="bg-yellow-500 text-white px-3 py-1 rounded-full text-sm font-semibold">PENDING</span>
											</c:when>
											<c:otherwise>
												<span
													class="bg-red-500 text-white px-3 py-1 rounded-full text-sm font-semibold">FAILED</span>
											</c:otherwise>
										</c:choose></td>
									<td class="py-2 px-4 border-b border-r truncate">${order.transactionUuid}</td>
									<td class="py-2 px-4 border-b">${order.orderDate}</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</div>

		</main>
	</div>

</body>
</html>
