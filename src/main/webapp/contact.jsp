<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <link rel="icon" type="image/png" href="images/Favicon.png">
    <title>Los Pollos Hermanos - Contact Us</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @font-face {
            font-family: 'JI Burrito';
            src: url('${pageContext.request.contextPath}/fonts/JI Burrito.ttf') format('truetype');
        }
        @font-face {
            font-family: 'Shannon Extra Bold Regular';
            src: url('${pageContext.request.contextPath}/fonts/Shannon Extra Bold Regular.ttf') format('truetype');
        }
        body {
            font-family: 'JI Burrito', sans-serif;
            background: linear-gradient(to bottom, #FFC107, #FFD54F);
            margin: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .hero-section {
            background: url('${pageContext.request.contextPath}/images/Contact.png') no-repeat center center/cover;
            min-height: 100vh;
            width: 100%;
            position: relative;
            color: white;
            z-index: 0;
        }
        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.0);
            z-index: 1;
        }
        .container {
            position: relative;
            z-index: 2;
        }
        .shannon-font {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
        }

        .contact-card h2 {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
        }
        label {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
        }
        /* Fade-in animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        .fade-in {
            animation: fadeIn 1s ease-in-out forwards;
        }
        .fade-in-delay-1 {
            animation: fadeIn 1s ease-in-out 0.3s forwards;
            opacity: 0;
        }
        .fade-in-delay-2 {
            animation: fadeIn 1s ease-in-out 0.6s forwards;
            opacity: 0;
        }
    </style>
</head>
<body class="text-black">
<jsp:include page="WEB-INF/views/header.jsp"/>

<div class="hero-section flex items-center justify-center">
    <div class="container px-4 py-12">
        <div class="flex flex-col items-center text-center text-black mt-20">
            <h2 class="text-4xl text-maroon md:text-3xl font-bold mb-4 drop-shadow-lg shannon-font fade-in">
                Get in touch with us for any query you may have for us!
            </h2>

            <div class="border-2 border-yellow rounded-xl px-10 py-6 shadow-xl max-w-md w-full fade-in-delay-1">
                <h3 class="text-2xl font-extrabold text-white mb-4 shannon-font drop-shadow-xl">LOS POLLOS HERMANOS LK</h3>
                <div class="flex items-center justify-center mb-2 space-x-3">
                    <span class="text-xl font-medium text-white shannon-font drop-shadow-xl">011 5 555 555</span>
                </div>
                <div class="flex items-center justify-center space-x-3">
                    <span class="text-xl font-medium text-white shannon-font drop-shadow-xl">info@lospolloshermanos.lk</span>
                </div>
            </div>
            <div class="my-5"></div>
            <p class="text-4xl text-maroon md:text-2xl font-bold mb-4 drop-shadow-lg fade-in-delay-2">FLIPPING ANSWERS FASTER THAN OUR GRILLS.</p>
        </div>
    </div>
</div>

<jsp:include page="WEB-INF/views/footer.jsp"/>

<script>
    tailwind.config = {
        theme: {
            extend: {
                colors: {
                    'yellow': '#FFC107',
                    'blue': '#3977d6',
                    'maroon': '#8B0000'
                }
            }
        }
    }
</script>
</body>
</html>