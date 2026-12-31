<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/Favicon.png">
    <title>Los Pollos Hermanos - Table Reservation</title>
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
            background: url('${pageContext.request.contextPath}/images/Reserve.png') no-repeat center center/cover;
            height: 100vh;
            width: 100vw;
            position: relative;
            color: white;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.0);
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
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease;
            position: relative;
            z-index: 3;
        }
        .form-container:hover {
            transform: translateY(-5px);
        }
        .form-container label {
            text-shadow: none !important;
        }
        input[type="text"],
        input[type="date"],
        input[type="number"],
        select {
            font-family: 'Shannon Extra Bold Regular', sans-serif !important;
            position: relative;
            z-index: 4;
            border: 2px solid #8B0000;
            color: #8B0000 !important;
            background-color: #FFFFFF !important;
            appearance: auto;
            padding: 0.75rem;
        }
        select {
            -webkit-appearance: menulist;
            -moz-appearance: menulist;
            appearance: none;
        }
        .shannon-font {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
        }
        #selectTableBtn {
            font-family: 'JI Burrito', sans-serif !important;
            background: linear-gradient(45deg, #8B0000, #A52A2A);
            border: 2px solid #3977d6;
            padding: 14px 28px;
            font-size: 1.6rem;
            color: #FFC107;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.5);
            border-radius: 12px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
            position: relative;
            z-index: 4;
        }
        #selectTableBtn:hover {
            background: linear-gradient(45deg, #3977d6, #0047AB);
            color: #FFFFFF;
            transform: scale(1.1);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.4);
        }
        #selectTableBtn:disabled {
            background: #666;
            cursor: not-allowed;
        }
        .fade-in {
            animation: fadeIn 1s ease-in forwards;
        }
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body class="text-black">
<jsp:include page="/WEB-INF/views/header.jsp"/>
<div class="hero-section fade-in">
    <div class="my-40"></div>
    <div class="container mx-auto p-8 flex-grow flex justify-end">
        <div class="form-container p-10 rounded-3xl max-w-md w-full ml-0 fade-in">
            <form id="reservationForm" action="${pageContext.request.contextPath}/tables.jsp" method="get" class="space-y-8">
                <input type="hidden" name="fromReservation" value="true">
                <div>
                    <label for="name" class="block text-lg font-medium shannon-font text-maroon">NAME</label>
                    <input type="text" id="name" name="name" value="${sessionScope.user != null ? sessionScope.user.fullName : ''}" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue" ${sessionScope.user != null ? 'readonly' : ''} required>
                    <p id="nameError" class="text-red-600 text-sm mt-1 hidden">Name must be at least 2 characters long.</p>
                </div>
                <div>
                    <label for="date" class="block text-lg font-medium shannon-font text-maroon">DATE</label>
                    <input type="date" id="date" name="date" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue" required>
                    <p id="dateError" class="text-red-600 text-sm mt-1 hidden">Please select a future date.</p>
                </div>
                <div>
                    <label for="time" class="block text-lg font-medium shannon-font text-maroon">TIME</label>
                    <select id="time" name="time" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue" required>
                        <option value="" disabled selected>SELECT A TIME</option>
                        <option value="09:30 AM">09:30 AM</option>
                        <option value="10:00 AM">10:00 AM</option>
                        <option value="10:30 AM">10:30 AM</option>
                        <option value="11:00 AM">11:00 AM</option>
                        <option value="11:30 AM">11:30 AM</option>
                        <option value="12:00 PM">12:00 PM</option>
                        <option value="12:30 PM">12:30 PM</option>
                        <option value="01:00 PM">01:00 PM</option>
                        <option value="01:30 PM">01:30 PM</option>
                        <option value="02:00 PM">02:00 PM</option>
                        <option value="02:30 PM">02:30 PM</option>
                        <option value="03:00 PM">03:00 PM</option>
                        <option value="03:30 PM">03:30 PM</option>
                        <option value="04:00 PM">04:00 PM</option>
                        <option value="04:30 PM">04:30 PM</option>
                        <option value="05:00 PM">05:00 PM</option>
                        <option value="05:30 PM">05:30 PM</option>
                        <option value="06:00 PM">06:00 PM</option>
                        <option value="06:30 PM">06:30 PM</option>
                        <option value="07:00 PM">07:00 PM</option>
                        <option value="07:30 PM">07:30 PM</option>
                        <option value="08:00 PM">08:00 PM</option>
                        <option value="08:30 PM">08:30 PM</option>
                        <option value="09:00 PM">09:00 PM</option>
                        <option value="09:30 PM">09:30 PM</option>
                    </select>
                    <p id="timeError" class="text-red-600 text-sm mt-1 hidden">Please select a valid time.</p>
                </div>
                <div>
                    <label for="partySize" class="block text-lg font-medium shannon-font text-maroon">PARTY SIZE</label>
                    <input type="number" id="partySize" name="partySize" min="1" class="mt-2 p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue focus:border-blue" required>
                    <p id="partySizeError" class="text-red-600 text-sm mt-1 hidden">Party size must be at least 1.</p>
                </div>
                <div class="text-center">
                    <button type="submit" id="selectTableBtn">Select Table</button>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>

<script>
    tailwind.config = { theme: { extend: { colors: { 'yellow': '#FFC107', 'blue': '#3977d6', 'maroon': '#8B0000' } } } }

    document.addEventListener('DOMContentLoaded', () => {
        const form = document.getElementById('reservationForm');
        const nameInput = document.getElementById('name');
        const dateInput = document.getElementById('date');
        const timeSelect = document.getElementById('time');
        const partySizeInput = document.getElementById('partySize');
        const selectTableBtn = document.getElementById('selectTableBtn');
        const nameError = document.getElementById('nameError');
        const dateError = document.getElementById('dateError');
        const timeError = document.getElementById('timeError');
        const partySizeError = document.getElementById('partySizeError');

        // Input validation for name
        nameInput.addEventListener('input', () => {
            if (nameInput.value.length < 2) {
                nameError.classList.remove('hidden');
                nameInput.classList.add('border-red-600');
            } else {
                nameError.classList.add('hidden');
                nameInput.classList.remove('border-red-600');
            }
        });

        // Input validation for date
        dateInput.addEventListener('change', () => {
            const selectedDate = new Date(dateInput.value);
            const today = new Date();
            today.setHours(0, 0, 0, 0);
            if (selectedDate <= today) {
                dateError.classList.remove('hidden');
                dateInput.classList.add('border-red-600');
            } else {
                dateError.classList.add('hidden');
                dateInput.classList.remove('border-red-600');
            }
            dateInput.style.color = '#000000';
        });

        // Input validation for time
        timeSelect.addEventListener('change', () => {
            if (!timeSelect.value) {
                timeError.classList.remove('hidden');
                timeSelect.classList.add('border-red-600');
            } else {
                timeError.classList.add('hidden');
                timeSelect.classList.remove('border-red-600');
            }
            timeSelect.style.color = '#000000';
        });

        // Input validation for party size
        partySizeInput.addEventListener('input', () => {
            if (partySizeInput.value < 1) {
                partySizeError.classList.remove('hidden');
                partySizeInput.classList.add('border-red-600');
            } else {
                partySizeError.classList.add('hidden');
                partySizeInput.classList.remove('border-red-600');
            }
        });

        // Authentication check for Select Table button
        selectTableBtn.addEventListener('click', async (e) => {
            e.preventDefault(); // Prevent default form submission

            // Validate form inputs first
            let hasError = false;

            if (nameInput.value.length < 2) {
                nameError.classList.remove('hidden');
                nameInput.classList.add('border-red-600');
                hasError = true;
            }

            const selectedDate = new Date(dateInput.value);
            const today = new Date();
            today.setHours(0, 0, 0, 0);
            if (selectedDate <= today) {
                dateError.classList.remove('hidden');
                dateInput.classList.add('border-red-600');
                hasError = true;
            }

            if (!timeSelect.value) {
                timeError.classList.remove('hidden');
                timeSelect.classList.add('border-red-600');
                hasError = true;
            }

            if (partySizeInput.value < 1) {
                partySizeError.classList.remove('hidden');
                partySizeInput.classList.add('border-red-600');
                hasError = true;
            }

            if (hasError) {
                Swal.fire({
                    icon: 'error',
                    title: 'Oops...',
                    text: 'Please fix the errors in the form before submitting!',
                    confirmButtonColor: '#8B0000',
                    customClass: {
                        popup: 'swal2-font',
                        htmlContainer: 'swal2-html-container'
                    }
                });
                return;
            }

            // Perform authentication check
            try {
                const response = await fetch('${pageContext.request.contextPath}/auth/check', {
                    method: 'GET',
                    credentials: 'same-origin'
                });
                const data = await response.json();
                if (data.isAuthenticated) {
                    // If authenticated, submit the form
                    form.submit();
                } else {
                    // If not authenticated, show login prompt
                    Swal.fire({
                        icon: 'warning',
                        title: 'Login Required',
                        text: 'Please log in to reserve a table.',
                        confirmButtonColor: '#8B0000',
                        confirmButtonText: 'Go to Login',
                        showCancelButton: true,
                        cancelButtonColor: '#666',
                        cancelButtonText: 'Cancel',
                        customClass: {
                            popup: 'swal2-font',
                            htmlContainer: 'swal2-html-container'
                        }
                    }).then((result) => {
                        if (result.isConfirmed) {
                            window.location.href = '${pageContext.request.contextPath}/login?redirect=tables';
                        }
                    });
                }
            } catch (error) {
                console.error('Error checking authentication:', error);
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: 'Failed to verify login status. Please try again.',
                    confirmButtonColor: '#8B0000',
                    customClass: {
                        popup: 'swal2-font',
                        htmlContainer: 'swal2-html-container'
                    }
                });
            }
        });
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