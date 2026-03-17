<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Contact Us - GharBagaincha</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 font-sans">

    <%@ include file="menu.jsp" %>

    <!-- HERO SECTION -->
    <section class="bg-green-700 text-white py-10 shadow-md">
        <div class="max-w-6xl mx-auto text-center px-5">
            <h1 class="text-5xl md:text-6xl font-extrabold mb-3 tracking-wide">Contact Us</h1>
            <p class="text-lg md:text-xl text-green-200">Have a question? We’re here to help you bring greenery into your home.</p>
        </div>
    </section>

    <!-- CONTACT FORM & INFO -->
    <section class="max-w-7xl mx-auto py-16 px-6">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-10">
            
            <!-- Contact Form -->
            <div class="bg-white rounded-xl shadow p-8">
                <h2 class="text-3xl font-bold text-gray-800 mb-6">Send us a message</h2>
                <form action="${pageContext.request.contextPath}/contactSubmit" method="post" class="space-y-4">
                    <div>
                        <label class="block text-gray-700 font-semibold mb-1">Name</label>
                        <input type="text" name="name" placeholder="Your Name"
                               class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-green-700">
                    </div>
                    <div>
                        <label class="block text-gray-700 font-semibold mb-1">Email</label>
                        <input type="email" name="email" placeholder="Your Email"
                               class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-green-700">
                    </div>
                    <div>
                        <label class="block text-gray-700 font-semibold mb-1">Message</label>
                        <textarea name="message" placeholder="Your Message" rows="5"
                                  class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-green-700"></textarea>
                    </div>
                    <button type="submit"
                            class="px-6 py-3 bg-green-700 text-white rounded-lg font-semibold hover:bg-black transition">
                        Send Message
                    </button>
                </form>
            </div>

            <!-- Contact Info -->
            <div class="bg-green-50 rounded-xl shadow p-8">
                <h2 class="text-3xl font-bold text-gray-800 mb-6">Our Contact Info</h2>
                <p class="text-gray-700 mb-4">
                    <strong>Address:</strong> Kathmandu, Nepal
                </p>
                <p class="text-gray-700 mb-4">
                    <strong>Phone:</strong> +977 9801234567
                </p>
                <p class="text-gray-700 mb-4">
                    <strong>Email:</strong> info@gharbagaincha.com
                </p>
                <p class="text-gray-700 mb-4">
                    <strong>Follow Us:</strong> 
                    <a href="#" class="text-green-700 hover:underline">Facebook</a>, 
                    <a href="#" class="text-green-700 hover:underline">Instagram</a>
                </p>
                <img src="${pageContext.request.contextPath}/uploads/product_image/contact_banner.webp"
                     alt="contact_banner" class="rounded-xl shadow-lg w-full h-auto mt-6 object-cover">
            </div>

        </div>
    </section>

    <%@ include file="footer.jsp" %>

</body>
</html>
