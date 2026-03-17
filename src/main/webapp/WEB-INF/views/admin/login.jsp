<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-r from-gray-800 to-gray-600 h-screen flex items-center justify-center">

    <div class="bg-white shadow-lg rounded-lg p-8 w-96">
        <h2 class="text-2xl font-semibold text-center text-gray-800 mb-6">Admin Login</h2>

        <!-- Error message -->
        <c:if test="${param.error != null}">
            <div class="bg-red-100 text-red-700 text-sm px-4 py-2 rounded mb-4 text-center">
                Invalid username or password
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/admin/login" class="space-y-4">
            <div>
                <label class="block text-gray-700 text-sm mb-1">Username</label>
                <input type="text" name="username" placeholder="Enter admin username"
                       class="w-full px-3 py-2 border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-gray-500" required>
            </div>

            <div>
                <label class="block text-gray-700 text-sm mb-1">Password</label>
                <input type="password" name="password" placeholder="Enter admin password"
                       class="w-full px-3 py-2 border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-gray-500" required>
            </div>

            <button type="submit"
                    class="w-full bg-gray-700 text-white py-2 rounded hover:bg-black transition-colors font-medium">
                Login
            </button>
        </form>

        <div class="mt-4 text-center text-sm text-gray-600">
            Back to <a href="${pageContext.request.contextPath}/" class="text-gray-800 hover:underline font-medium">Home</a>
        </div>
    </div>

</body>
</html>
