<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>
<script src="https://cdn.tailwindcss.com"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body class="bg-gray-100">

<!-- ================= FLASH MESSAGE ================= -->
<c:if test="${not empty message}">
    <script>
        let msgType = "${messageType}";
        let msgText = "${message}";
        Swal.fire({
            icon: msgType === 'success' ? 'success' : 'error',
            title: msgType === 'success' ? 'Success!' : 'Oops...',
            text: msgText,
            showConfirmButton: true
        }).then((result) => {
            if(msgType === 'success' && result.isConfirmed){
                window.location.href = '${pageContext.request.contextPath}/user/login';
            }
        });
    </script>
</c:if>

<div class="max-w-xl mx-auto mt-12 bg-white shadow-lg rounded-xl p-8">
    <h2 class="text-2xl font-bold mb-6 text-center">Create an Account</h2>

    <form action="${pageContext.request.contextPath}/user/register" method="post" class="space-y-5">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

        <!-- First Name -->
        <div>
            <label class="block font-semibold">First Name</label>
            <input type="text" name="firstName" class="w-full border p-2 rounded" required>
        </div>
        <!-- Last Name -->
        <div>
            <label class="block font-semibold">Last Name</label>
            <input type="text" name="lastName" class="w-full border p-2 rounded" required>
        </div>
        <!-- Address -->
        <div>
            <label class="block font-semibold">Address</label>
            <input type="text" name="address" class="w-full border p-2 rounded" required>
        </div>
        <!-- Email -->
        <div>
            <label class="block font-semibold">Email</label>
            <input type="email" name="email" class="w-full border p-2 rounded" required>
        </div>
        <!-- Phone -->
        <div>
            <label class="block font-semibold">Phone</label>
            <input type="text" name="phone" class="w-full border p-2 rounded" required>
        </div>
        <!-- Username -->
        <div>
            <label class="block font-semibold">Username</label>
            <input type="text" name="username" class="w-full border p-2 rounded" required>
        </div>
        <!-- Password -->
        <div>
            <label class="block font-semibold">Password</label>
            <input type="password" name="password" class="w-full border p-2 rounded" required>
        </div>
        <!-- Confirm Password -->
        <div>
            <label class="block font-semibold">Confirm Password</label>
            <input type="password" name="cpassword" class="w-full border p-2 rounded" required>
        </div>

        <button type="submit"
            class="w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-800 transition">
            Register
        </button>
    </form>
</div>

</body>
</html>