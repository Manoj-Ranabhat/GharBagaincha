<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Profile</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex items-center justify-center p-6">

<div class="w-full max-w-4xl">

    <!-- Back to Homepage Button -->
    <div class="mb-6">
        <a href="${pageContext.request.contextPath}/user/home"
           class="inline-block bg-gray-200 text-gray-800 px-4 py-2 rounded hover:bg-gray-300 transition">
            &larr; Back to Homepage
        </a>
    </div>

    <h1 class="text-3xl font-bold text-gray-800 mb-8 text-center">Your Profile</h1>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">

        <!-- Profile Info Update -->
        <div class="bg-white shadow-lg rounded-lg p-6">
            <h2 class="text-xl font-semibold text-gray-700 mb-4 border-b pb-2">Update Information</h2>

            <c:if test="${not empty message}">
                <div class="bg-green-100 text-green-800 p-2 mb-4 rounded">${message}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/user/profile" method="post" class="space-y-4">
                <div>
                    <label class="block text-gray-600 mb-1">First Name</label>
                    <input type="text" name="firstName" value="${user.firstName}" class="w-full border rounded p-2 focus:ring-2 focus:ring-blue-400">
                </div>

                <div>
                    <label class="block text-gray-600 mb-1">Last Name</label>
                    <input type="text" name="lastName" value="${user.lastName}" class="w-full border rounded p-2 focus:ring-2 focus:ring-blue-400">
                </div>

                <div>
                    <label class="block text-gray-600 mb-1">Email</label>
                    <input type="email" name="email" value="${user.email}" class="w-full border rounded p-2 focus:ring-2 focus:ring-blue-400">
                </div>

                <div>
                    <label class="block text-gray-600 mb-1">Phone</label>
                    <input type="text" name="phone" value="${user.phone}" class="w-full border rounded p-2 focus:ring-2 focus:ring-blue-400">
                </div>

                <div>
                    <label class="block text-gray-600 mb-1">Address</label>
                    <input type="text" name="address" value="${user.address}" class="w-full border rounded p-2 focus:ring-2 focus:ring-blue-400">
                </div>

                <div>
                    <label class="block text-gray-600 mb-1">Username</label>
                    <input type="text" name="username" value="${user.username}" class="w-full border rounded p-2 bg-gray-100" readonly>
                </div>

                <button type="submit" class="w-full bg-blue-500 text-white py-2 rounded hover:bg-blue-600 transition">Update Profile</button>
            </form>
        </div>

        <!-- Password Change -->
        <div class="bg-white shadow-lg rounded-lg p-6">
            <h2 class="text-xl font-semibold text-gray-700 mb-4 border-b pb-2">Change Password</h2>

            <form action="${pageContext.request.contextPath}/user/changePassword" method="post" class="space-y-4">
                <div>
                    <label class="block text-gray-600 mb-1">Current Password</label>
                    <input type="password" name="currentPassword" class="w-full border rounded p-2 focus:ring-2 focus:ring-green-400" required>
                </div>

                <div>
                    <label class="block text-gray-600 mb-1">New Password</label>
                    <input type="password" name="newPassword" class="w-full border rounded p-2 focus:ring-2 focus:ring-green-400" required>
                </div>

                <div>
                    <label class="block text-gray-600 mb-1">Confirm New Password</label>
                    <input type="password" name="confirmPassword" class="w-full border rounded p-2 focus:ring-2 focus:ring-green-400" required>
                </div>

                <button type="submit" class="w-full bg-green-500 text-white py-2 rounded hover:bg-green-600 transition">Change Password</button>
            </form>

            <c:if test="${not empty passwordMessage}">
                <div class="bg-yellow-100 text-yellow-800 p-2 mt-4 rounded">${passwordMessage}</div>
            </c:if>
        </div>

    </div>
</div>

</body>
</html>
