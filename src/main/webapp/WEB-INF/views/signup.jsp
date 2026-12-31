<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/Favicon.png">
    <title>Los Pollos Hermanos - Sign Up</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
            font-family: 'Shannon Extra Bold Regular', sans-serif;
            background: linear-gradient(to bottom, #FFC107, #FFD54F);
            margin: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .header-bar {
            background: #3977d6;
            padding: 1rem 0;
        }
        .zigzag {
            width: 120px;
            height: 12px;
            background: linear-gradient(45deg, transparent 45%, #FFD54F 45%, #f8c625 55%, transparent 55%),
            linear-gradient(-45deg, transparent 45%, #FFD54F 45%, #f8c625 55%, transparent 55%);
            background-size: 24px 24px;
            margin: 0 auto;
        }
        .hero-section {
            background: url('${pageContext.request.contextPath}/images/Signup.png') no-repeat center center/cover;
            height: 100vh;
            width: 100vw;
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
        .form-container {
            background: rgba(255, 255, 255, 0.95);
            border: 4px solid #8B0000;
            border-radius: 20px;
            transition: transform 0.3s ease;
            position: relative;
            z-index: 3;
            font-family: 'Shannon Extra Bold Regular', sans-serif;
        }
        .form-container:hover {
            transform: translateY(-5px);
        }
        input[type="text"],
        input[type="password"],
        input[type="email"],
        input[type="tel"] {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
            position: relative;
            z-index: 4;
            color: #8B0000;
            background-color: #FFFFFF;
            padding: 0.75rem;
            border: 2px solid #8B0000;
            border-radius: 8px;
            width: 100%;
        }
        #submitBtn {
            font-family: 'JI Burrito', sans-serif;
            background: linear-gradient(45deg, #8B0000, #A52A2A);
            border: 2px solid #3977d6;
            padding: 10px 40px;
            font-size: 1.6rem;
            color: #FFC107;
            border-radius: 12px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
            position: relative;
            z-index: 4;
        }
        #submitBtn:hover {
            background: linear-gradient(45deg, #3977d6, #0047AB);
            color: #FFFFFF;
            transform: scale(1.1);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.4);
        }
        .fade-in {
            animation: fadeIn 1s ease-in forwards;
        }
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body class="text-black">
<jsp:include page="header.jsp"/>

<div class="hero-section fade-in">
    <div class="my-20"></div>
    <div class="container mx-auto p-8 flex-grow">
        <div class="flex justify-end pl-12">
            <div class="form-container p-10 rounded-3xl max-w-xl fade-in">
                <form id="signupForm" action="${pageContext.request.contextPath}/register" method="post" class="space-y-6">
                    <div>
                        <label for="username" class="block text-lg font-medium text-maroon">USERNAME</label>
                        <input type="text" id="username" name="username" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue" required>
                        <p id="usernameError" class="text-red-600 text-sm mt-1 hidden">Username must be at least 3 characters long.</p>
                    </div>
                    <div>
                        <label for="fullName" class="block text-lg font-medium text-maroon">FULL NAME</label>
                        <input type="text" id="fullName" name="fullName" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue" required>
                        <p id="fullNameError" class="text-red-600 text-sm mt-1 hidden">Full name must be at least 2 characters long.</p>
                    </div>
                    <div>
                        <label for="email" class="block text-lg font-medium text-maroon">EMAIL</label>
                        <input type="email" id="email" name="email" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue">
                        <p id="emailError" class="text-red-600 text-sm mt-1 hidden">Please enter a valid email address.</p>
                    </div>
                    <div>
                        <label for="phone" class="block text-lg font-medium text-maroon">PHONE</label>
                        <input type="tel" id="phone" name="phone" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue">
                    </div>
                    <div>
                        <label for="password" class="block text-lg font-medium text-maroon">PASSWORD</label>
                        <input type="password" id="password" name="password" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue" required>
                        <p id="passwordError" class="text-red-600 text-sm mt-1 hidden">Password must be at least 6 characters long.</p>
                    </div>
                    <div>
                        <label for="confirmPassword" class="block text-lg font-medium text-maroon">CONFIRM PASSWORD</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue" required>
                        <p id="confirmPasswordError" class="text-red-600 text-sm mt-1 hidden">Passwords do not match.</p>
                    </div>
                    <div class="text-center">
                        <button type="submit" id="submitBtn">Sign Up</button>
                    </div>
                    <div class="text-center mt-4">
                        <p class="text-maroon">Already have an account? <a
                                href="${pageContext.request.contextPath}/login" class="text-blue hover:underline">login
                        </a></p>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<div class="h-20"></div>
<jsp:include page="footer.jsp"/>

<script>
    tailwind.config = { theme: { extend: { colors: { 'yellow': '#FFC107', 'blue': '#3977d6', 'maroon': '#8B0000' } } } }

    document.addEventListener('DOMContentLoaded', () => {
        const form = document.getElementById('signupForm');
        const usernameInput = document.getElementById('username');
        const fullNameInput = document.getElementById('fullName');
        const emailInput = document.getElementById('email');
        const passwordInput = document.getElementById('password');
        const confirmPasswordInput = document.getElementById('confirmPassword');
        const usernameError = document.getElementById('usernameError');
        const fullNameError = document.getElementById('fullNameError');
        const emailError = document.getElementById('emailError');
        const passwordError = document.getElementById('passwordError');
        const confirmPasswordError = document.getElementById('confirmPasswordError');

        // Real-time validation
        usernameInput.addEventListener('input', () => {
            if (usernameInput.value.length < 3) {
                usernameError.classList.remove('hidden');
                usernameInput.classList.add('border-red-600');
            } else {
                usernameError.classList.add('hidden');
                usernameInput.classList.remove('border-red-600');
            }
        });

        fullNameInput.addEventListener('input', () => {
            if (fullNameInput.value.length < 2) {
                fullNameError.classList.remove('hidden');
                fullNameInput.classList.add('border-red-600');
            } else {
                fullNameError.classList.add('hidden');
                fullNameInput.classList.remove('border-red-600');
            }
        });

        emailInput.addEventListener('input', () => {
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (emailInput.value && !emailRegex.test(emailInput.value)) {
                emailError.classList.remove('hidden');
                emailInput.classList.add('border-red-600');
            } else {
                emailError.classList.add('hidden');
                emailInput.classList.remove('border-red-600');
            }
        });

        passwordInput.addEventListener('input', () => {
            if (passwordInput.value.length < 6) {
                passwordError.classList.remove('hidden');
                passwordInput.classList.add('border-red-600');
            } else {
                passwordError.classList.add('hidden');
                passwordInput.classList.remove('border-red-600');
            }

            // Check confirm password match
            if (confirmPasswordInput.value && passwordInput.value !== confirmPasswordInput.value) {
                confirmPasswordError.classList.remove('hidden');
                confirmPasswordInput.classList.add('border-red-600');
            } else if (confirmPasswordInput.value) {
                confirmPasswordError.classList.add('hidden');
                confirmPasswordInput.classList.remove('border-red-600');
            }
        });

        confirmPasswordInput.addEventListener('input', () => {
            if (passwordInput.value !== confirmPasswordInput.value) {
                confirmPasswordError.classList.remove('hidden');
                confirmPasswordInput.classList.add('border-red-600');
            } else {
                confirmPasswordError.classList.add('hidden');
                confirmPasswordInput.classList.remove('border-red-600');
            }
        });

        form.addEventListener('submit', (e) => {
            // Validate all fields before submission
            let isValid = true;

            if (usernameInput.value.length < 3) {
                usernameError.classList.remove('hidden');
                usernameInput.classList.add('border-red-600');
                isValid = false;
            }

            if (fullNameInput.value.length < 2) {
                fullNameError.classList.remove('hidden');
                fullNameInput.classList.add('border-red-600');
                isValid = false;
            }

            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (emailInput.value && !emailRegex.test(emailInput.value)) {
                emailError.classList.remove('hidden');
                emailInput.classList.add('border-red-600');
                isValid = false;
            }

            if (passwordInput.value.length < 6) {
                passwordError.classList.remove('hidden');
                passwordInput.classList.add('border-red-600');
                isValid = false;
            }

            if (passwordInput.value !== confirmPasswordInput.value) {
                confirmPasswordError.classList.remove('hidden');
                confirmPasswordInput.classList.add('border-red-600');
                isValid = false;
            }

            if (!isValid) {
                e.preventDefault();
                return;
            }

            e.preventDefault();
            Swal.fire({
                title: 'Confirm Registration',
                icon: 'question',
                showCancelButton: true,
                confirmButtonColor: '#8B0000',
                cancelButtonColor: '#666',
                confirmButtonText: 'Confirm',
                cancelButtonText: 'Cancel'
            }).then((result) => {
                if (result.isConfirmed) {
                    form.submit();
                }
            });
        });

        <c:if test="${not empty error}">
        Swal.fire({
            icon: 'error',
            title: 'Registration Failed',
            text: '${error}',
            confirmButtonColor: '#8B0000'
        });
        </c:if>
    });
</script>

<style>
    .swal2-font {
        font-family: 'Shannon Extra Bold Regular', sans-serif !important;
        font-size: 1.2rem !important;
    }
    .swal2-html-container {
        font-family: 'Shannon Extra Bold Regular', sans-serif !important;
        font-size: 1.2rem !important;
    }
</style>
</body>
</html>