<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <title>Los Pollos Hermanos - Admin Dashboard</title>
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
            font-family: 'JI Burrito', sans-serif;
            background: linear-gradient(to bottom, #FFC107, #FFD54F);
            margin: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .header-bar {
            background: #003087;
            padding: 1rem 0;
        }
        .zigzag {
            width: 120px;
            height: 12px;
            background: linear-gradient(45deg, transparent 45%, #8B0000 45%, #8B0000 55%, transparent 55%),
            linear-gradient(-45deg, transparent 45%, #8B0000 45%, #8B0000 55%, transparent 55%);
            background-size: 24px 24px;
            margin: 0 auto;
        }
        .reservation-card {
            background: rgba(255, 255, 255, 0.95);
            border: 2px solid #8B0000;
            transition: all 0.3s ease;
        }
        .reservation-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
        .reservation-details {
            font-family: 'Shannon Extra Bold Regular', sans-serif !important;
        }
        .action-btn {
            padding: 6px 16px;
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        .edit-btn {
            background: #003087;
            color: white;
        }
        .edit-btn:hover {
            background: #8B0000;
        }
        .delete-btn {
            background: #8B0000;
            color: white;
        }
        .delete-btn:hover {
            background: #003087;
        }
        .fade-in {
            animation: fadeIn 1s ease-in forwards;
        }
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        /* Responsive Sidebar */
        .sidebar {
            transition: transform 0.3s ease-in-out;
        }
        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
                position: fixed;
                top: 0;
                left: 0;
                height: 100%;
                z-index: 50;
            }
            .sidebar.open {
                transform: translateX(0);
            }
            .main-content {
                margin-left: 0 !important;
            }
        }
    </style>
</head>
<body class="text-black">
<!-- Access Control -->
<c:if test="${sessionScope.user == null || !sessionScope.user.isAdmin}">
    <c:redirect url="/login.jsp"/>
</c:if>

<jsp:include page="header.jsp"/>

<!-- Hamburger Menu for Mobile -->
<div class="md:hidden p-4">
    <button id="menuToggle" class="text-maroon focus:outline-none">
        <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16m-7 6h7"></path>
        </svg>
    </button>
</div>

<div class="flex min-h-screen">
    <!-- Sidebar -->
    <div id="sidebar" class="sidebar w-64 bg-white border-r-2 border-maroon p-6 md:block">
        <div class="mb-8">
            <h2 class="text-2xl font-bold text-maroon">Admin Menu</h2>
        </div>
        <ul class="space-y-4">
            <li>
                <a href="${pageContext.request.contextPath}/reservations" class="block p-3 bg-blue text-white rounded-lg">Reservations</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/users" class="block p-3 bg-white border-2 border-maroon rounded-lg text-maroon hover:bg-blue hover:text-white">Users</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/add-tables" class="block p-3 bg-white border-2 border-maroon rounded-lg text-maroon hover:bg-blue hover:text-white">Add Tables</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin" class="block p-3 bg-white border-2 border-maroon rounded-lg text-maroon hover:bg-blue hover:text-white">Admin</a>
            </li>
        </ul>
    </div>

    <!-- Main Content -->
    <div class="flex-grow main-content md:ml-64">
        <div class="container mx-auto p-8 flex-grow">
            <!-- Feedback Messages -->
            <c:if test="${not empty successMessage}">
            <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative mb-6" role="alert">
                <span class="block sm:inline">${successMessage}</span>
            </div>
            </c:if>
            <c:if test="${not empty errorMessage}">
            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative mb-6" role="alert">
                <span class="block sm:inline">${errorMessage}</span>
            </div>
            </c:if>

            <div class="text-center mb-12 fade-in">
                <div class="zigzag mb-6"></div>
                <h1 class="text-5xl font-bold text-maroon drop-shadow-lg">Current Reservations</h1>
                <div class="zigzag mt-6"></div>
            </div>
            <div class="bg-white p-8 rounded-xl shadow-lg border border-maroon max-w-3xl mx-auto fade-in">
                <input type="text" id="searchInput" placeholder="Search by name..." class="p-3 w-full border border-maroon rounded-lg focus:ring-2 focus:ring-blue mb-6" style="font-family: Arial, sans-serif;">
                <c:if test="${not empty reservations}">
                <ul id="reservationList" class="space-y-6">
                    <c:forEach var="reservation" items="${reservations}" varStatus="loop">
                    <li class="reservation-card p-6 rounded-lg flex justify-between items-center" data-name="${reservation.name.toLowerCase()}">
                                <span class="text-lg text-maroon reservation-details">
                                    ${reservation.name} - ${reservation.date} at