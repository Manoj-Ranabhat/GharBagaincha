<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<html>
<head>
<title>My Cart</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen flex flex-col">

	<%@ include file="menu.jsp"%>

	<section class="flex-1 max-w-7xl mx-auto py-12 px-6">
		<h1 class="text-4xl font-bold mb-8">My Cart</h1>

		<!-- Success Message -->
		<c:if test="${not empty successMessage}">
			<div class="bg-green-100 text-green-800 p-4 rounded mb-6 shadow">
				${successMessage}</div>
		</c:if>

		<!-- Error Message -->
		<c:if test="${not empty errorMessage}">
			<div class="bg-red-100 text-red-800 p-4 rounded mb-6 shadow">
				${errorMessage}</div>
		</c:if>

		<c:if test="${not empty cartList}">
			<div class="overflow-x-auto">
				<table class="w-full border-collapse border border-gray-300">
					<thead class="bg-gray-200">
						<tr>
							<th class="p-4 text-left">Product</th>
							<th class="p-4 text-center">Quantity</th>
							<th class="p-4 text-center">Price</th>
							<th class="p-4 text-center">Action</th>
						</tr>
					</thead>

					<tbody>
						<c:forEach var="item" items="${cartList}">
							<tr class="border-b hover:bg-gray-50">

								<!-- Product Image & Name -->
								<td class="flex items-center gap-4 p-4"><img
									src="${pageContext.request.contextPath}/uploads/product_image/${item.product.imageName}"
									alt="${item.product.name}"
									class="w-32 h-32 object-cover rounded-lg shadow" /> <span
									class="text-lg font-semibold text-gray-800">
										${item.product.name} </span></td>

								<!-- Quantity -->
								<td class="text-center p-4"><span
									class="px-3 py-1 border rounded-lg"> ${item.quantity} </span></td>

								<!-- Price -->
								<td class="text-center p-4 text-green-700 font-semibold text-lg">
									Rs. ${item.product.price * item.quantity}</td>

								<!-- Remove Button -->
								<td class="text-center p-4">
									<form
										action="${pageContext.request.contextPath}/user/cart/remove"
										method="post">

										<!-- CSRF TOKEN -->
										<input type="hidden" name="${_csrf.parameterName}"
											value="${_csrf.token}" /> <input type="hidden" name="cartId"
											value="${item.id}" />

										<button type="submit"
											class="bg-red-600 text-white px-4 py-2 rounded-lg hover:bg-red-700 transition">
											Remove</button>
									</form>
								</td>

							</tr>
						</c:forEach>
					</tbody>
				</table>

				<!-- Checkout Button -->
				<div class="mt-6 text-right">
					<form action="/user/cart/checkout" method="post">
						<button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700">Proceed to
							Checkout</button>
					</form>
				</div>

			</div>
		</c:if>

		<c:if test="${empty cartList}">
			<p class="text-gray-600 text-lg mt-6">Your cart is empty.</p>
		</c:if>

	</section>

	<%@ include file="footer.jsp"%>

</body>
</html>