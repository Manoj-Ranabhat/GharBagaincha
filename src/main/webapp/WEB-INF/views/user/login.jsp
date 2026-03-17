<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | GharBagaincha</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-gradient-to-br from-green-700 via-green-600 to-emerald-500 flex items-center justify-center">

    <div class="bg-white shadow-2xl rounded-2xl p-8 w-full max-w-md">

        <!-- Logo / Title -->
        <div class="text-center mb-6">
            <h1 class="text-3xl font-bold text-green-700">GharBagaincha</h1>
            <p class="text-gray-500 text-sm mt-1">Grow your garden with us 🌱</p>
        </div>

        <!-- Unified Message -->
        <c:if test="${not empty message}">
            <div class="${messageType == 'success' ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'} 
                        text-sm px-4 py-2 rounded-lg mb-4 text-center">
                ${message}
            </div>
        </c:if>

        <!-- Login Form -->
        <form method="post" action="${pageContext.request.contextPath}/login" class="space-y-5">

            <div>
                <label class="block text-gray-700 text-sm font-medium mb-1">Username</label>
                <input type="text" name="username" placeholder="Enter username"
                       class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-green-600"
                       required>
            </div>

            <div>
                <label class="block text-gray-700 text-sm font-medium mb-1">Password</label>
                <input type="password" name="password" placeholder="Enter password"
                       class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-green-600"
                       required>
            </div>

            <button type="submit"
                    class="w-full bg-green-600 text-white py-2 rounded-lg font-semibold hover:bg-green-700 transition">
                Login
            </button>
        </form>

        <!-- Footer -->
        <div class="mt-6 text-center text-sm text-gray-600">
            New to GharBagaincha?
            <a href="${pageContext.request.contextPath}/user/register"
               class="text-green-700 font-semibold hover:underline">
                Create an account
            </a>
        </div>

    </div>

</body>
</html>