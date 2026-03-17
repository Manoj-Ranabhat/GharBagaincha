<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Payment Successful - GharBagaincha</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-green-700 font-sans min-h-screen flex items-center justify-center">

    <!-- Success Card -->
    <div class="bg-white rounded-2xl shadow-xl p-10 max-w-md w-full text-center">
        <!-- Success Icon -->
        <svg class="mx-auto mb-6 w-24 h-24 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m7 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
        </svg>

        <!-- Heading -->
        <h1 class="text-4xl font-bold mb-3 text-gray-800">Payment Successful!</h1>
        <p class="text-gray-600 text-lg mb-6">Thank you for shopping with <span class="font-semibold">GharBagaincha</span>.</p>

        <!-- Payment Details -->
        <div class="bg-gray-100 rounded-lg p-6 text-left mb-6">
            <p class="mb-2"><span class="font-semibold">Order ID:</span> ${order.id}</p>
            <p class="mb-2"><span class="font-semibold">Total Amount Paid:</span> Rs. ${order.totalAmount}</p>
            <p class="mb-2"><span class="font-semibold">Payment Method:</span> eSewa</p>
            <p class="text-green-600 font-semibold mt-4">Your payment has been received successfully!</p>
        </div>

        <!-- Action Button -->
        <a href="${pageContext.request.contextPath}/user/home" 
           class="inline-block px-6 py-3 bg-green-700 text-white rounded-lg hover:bg-black transition">
           Go to Home
        </a>
    </div>

</body>
</html>