<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.restaurant.service.FeedbackService, com.restaurant.model.Feedback, com.restaurant.model.User, java.util.List" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/Favicon.png">
    <title>Los Pollos Hermanos - My Profile</title>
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
            background: url('${pageContext.request.contextPath}/images/indexback2.png') no-repeat center center/cover;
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
        .profile-container {
            background: rgba(255, 255, 255, 0.95);
            border: 4px solid #8B0000;
            border-radius: 20px;
            transition: transform 0.3s ease;
            position: relative;
            z-index: 3;
        }
        .profile-container:hover {
            transform: translateY(-5px);
        }
        .section-title {
            font-family: 'JI Burrito', sans-serif;
            font-size: 2.5rem;
            color: #8B0000;
            text-align: center;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
        }
        .reservation-card, .feedback-card {
            background: rgba(255, 255, 255, 0.95);
            border: 2px solid #8B0000;
            border-radius: 8px;
            padding: 1rem;
            margin-bottom: 1rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: all 0.3s ease;
        }
        .reservation-card:hover, .feedback-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
        .reservation-details, .feedback-details {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
            font-size: 1.1rem;
            color: #8B0000;
        }
        .action-btn {
            padding: 6px 16px;
            border-radius: 8px;
            transition: all 0.3s ease;
            font-family: 'Shannon Extra Bold Regular', sans-serif;
            font-size: 1rem;
            cursor: pointer;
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
        .add-btn {
            background: #4CAF50;
            color: white;
        }
        .add-btn:hover {
            background: #003087;
        }
        .tab-btn {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
            font-size: 1.2rem;
            padding: 0.75rem 1.5rem;
            border-radius: 8px 8px 0 0;
            border: 2px solid #8B0000;
            border-bottom: none;
            background: #FFFFFF;
            color: #8B0000;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .tab-btn.active {
            background: #8B0000;
            color: #FFFFFF;
        }
        .tab-content {
            display: none;
        }
        .tab-content.active {
            display: block;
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
    <div class="my-20"></div>
    <div class="container mx-auto p-8 flex-grow">
        <div class="text-center mb-12 fade-in">
            <div class="zigzag mb-6"></div>
            <h1 class="text-5xl font-bold text-yellow">My Profile</h1>
            <div class="zigzag mt-6"></div>
        </div>

        <!-- Tab Navigation -->
        <div class="flex justify-center mb-4">
            <button id="profile-tab" class="tab-btn active mr-2">Profile</button>
            <button id="reservations-tab" class="tab-btn mr-2">My Reservations</button>
            <button id="feedback-tab" class="tab-btn">My Feedback</button>
        </div>

        <!-- Profile Tab -->
        <div id="profile-content" class="tab-content active">
            <div class="profile-container p-10 rounded-3xl max-w-2xl mx-auto fade-in">
                <div class="mb-8">
                    <h2 class="text-3xl font-bold text-maroon mb-6">Account Information</h2>
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div>
                            <p class="text-lg font-medium text-gray-600">Username</p>
                            <p class="text-xl font-bold text-maroon">${user.username}</p>
                        </div>
                        <div>
                            <p class="text-lg font-medium text-gray-600">Full Name</p>
                            <p class="text-xl font-bold text-maroon">${user.fullName}</p>
                        </div>
                        <div>
                            <p class="text-lg font-medium text-gray-600">Email</p>
                            <p class="text-xl font-bold text-maroon">${user.email}</p>
                        </div>
                        <div>
                            <p class="text-lg font-medium text-gray-600">Phone</p>
                            <p class="text-xl font-bold text-maroon">${user.phone}</p>
                        </div>
                    </div>
                </div>
                <div class="flex justify-between">
                    <a href="${pageContext.request.contextPath}/profile/edit" class="action-btn edit-btn">Edit Profile</a>
                    <button id="delete-account-btn" class="action-btn delete-btn">Delete Account</button>
                </div>
            </div>
        </div>

        <!-- Reservations Tab -->
        <div id="reservations-content" class="tab-content">
            <div class="profile-container p-10 rounded-3xl max-w-3xl mx-auto fade-in">
                <div class="flex justify-between items-center mb-6">
                    <h2 class="text-3xl font-bold text-maroon">My Reservations</h2>
                    <a href="${pageContext.request.contextPath}/reserve.jsp" class="action-btn add-btn">Make New Reservation</a>
                </div>

                <c:if test="${not empty userReservations}">
                    <ul class="space-y-6">
                        <c:forEach var="reservation" items="${userReservations}" varStatus="loop">
                            <li class="reservation-card">
                                <span class="reservation-details">
                                    ${reservation.date} at
                                    <c:set var="hour" value="${fn:substringBefore(reservation.time, ':')}" />
                                    <c:set var="minute" value="${fn:substringAfter(reservation.time, ':')}" />
                                    <c:set var="hourNum" value="${hour}" />
                                    <c:set var="displayHour" value="${hourNum > 12 ? hourNum - 12 : (hourNum == 0 ? 12 : hourNum)}" />
                                    <c:set var="period" value="${hourNum < 12 ? 'AM' : 'PM'}" />
                                    ${displayHour}:${minute} ${period} (Party of ${reservation.partySize})
                                </span>
                                <div class="space-x-4">
                                    <a href="${pageContext.request.contextPath}/reservations/edit?index=${reservationIndexes[loop.index]}" class="action-btn edit-btn">Edit</a>
                                    <a href="${pageContext.request.contextPath}/reservations/delete?index=${reservationIndexes[loop.index]}" class="action-btn delete-btn" data-index="${loop.index}">Cancel</a>
                                </div>
                            </li>
                        </c:forEach>
                    </ul>
                </c:if>
                <c:if test="${empty userReservations}">
                    <p class="text-center text-maroon text-xl">You don't have any reservations yet.</p>
                </c:if>
            </div>
        </div>

        <!-- Feedback Tab -->
        <div id="feedback-content" class="tab-content">
            <div class="profile-container p-10 rounded-3xl max-w-5xl mx-auto fade-in">
                <div class="flex justify-between items-center mb-6">
                    <h2 class="text-3xl font-bold text-maroon">My Feedback</h2>
                    <a href="${pageContext.request.contextPath}/feedback/add" class="action-btn add-btn">Add New Feedback</a>
                </div>
                <%
                    User user = (User) session.getAttribute("user");
                    String username = (user != null) ? user.getUsername() : "";
                    FeedbackService feedbackService = FeedbackService.getInstance();
                    List<Feedback> userFeedbacks = feedbackService.getFeedbacksByUsername(username);
                    System.out.println("profile.jsp: Loaded " + userFeedbacks.size() + " feedbacks for user " + username);
                    pageContext.setAttribute("userFeedbacks", userFeedbacks);
                %>
                <c:choose>
                    <c:when test="${not empty userFeedbacks}">
                        <ul class="space-y-6">
                            <c:forEach var="feedback" items="${userFeedbacks}">
                                <li class="feedback-card">
                                    <div class="feedback-details">
                                        <div class="font-bold mb-2">${fn:escapeXml(feedback.username)}</div>
                                        <div>${fn:escapeXml(feedback.comment)}</div>
                                        <div class="text-sm text-gray-600 mt-2">Rating: ${feedback.rating}/5 - ${feedback.date}</div>
                                    </div>
                                    <div class="space-x-4">
                                        <button class="action-btn edit-btn edit-feedback-btn" data-feedback-id="${feedback.feedbackId}">Edit</button>
                                        <button class="action-btn delete-btn delete-feedback-btn" data-feedback-id="${feedback.feedbackId}">Delete</button>
                                    </div>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:when>
                    <c:otherwise>
                        <p class="text-center text-maroon text-xl">You haven't provided any feedback yet.</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>

<script>
    tailwind.config = { theme: { extend: { colors: { 'yellow': '#FFC107', 'blue': '#3977d6', 'maroon': '#8B0000' } } } }

    document.addEventListener('DOMContentLoaded', () => {
        // Debug feedback data
        console.log('userFeedbacks in profile.jsp:', ${userFeedbacks != null ? '"not null"' : '"null"'});
        console.log('userFeedbacks count:', ${userFeedbacks != null ? userFeedbacks.size() : 0});

        // Tab switching
        const profileTab = document.getElementById('profile-tab');
        const reservationsTab = document.getElementById('reservations-tab');
        const feedbackTab = document.getElementById('feedback-tab');
        const profileContent = document.getElementById('profile-content');
        const reservationsContent = document.getElementById('reservations-content');
        const feedbackContent = document.getElementById('feedback-content');

        profileTab.addEventListener('click', () => {
            profileTab.classList.add('active');
            reservationsTab.classList.remove('active');
            feedbackTab.classList.remove('active');
            profileContent.classList.add('active');
            reservationsContent.classList.remove('active');
            feedbackContent.classList.remove('active');
        });

        reservationsTab.addEventListener('click', () => {
            profileTab.classList.remove('active');
            reservationsTab.classList.add('active');
            feedbackTab.classList.remove('active');
            profileContent.classList.remove('active');
            reservationsContent.classList.add('active');
            feedbackContent.classList.remove('active');
        });

        feedbackTab.addEventListener('click', () => {
            profileTab.classList.remove('active');
            reservationsTab.classList.remove('active');
            feedbackTab.classList.add('active');
            profileContent.classList.remove('active');
            reservationsContent.classList.remove('active');
            feedbackContent.classList.add('active');
        });

        // Delete account confirmation
        const deleteAccountBtn = document.getElementById('delete-account-btn');
        if (deleteAccountBtn) {
            deleteAccountBtn.addEventListener('click', () => {
                Swal.fire({
                    title: 'Are you sure?',
                    text: "This will permanently delete your account and all associated data!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#8B0000',
                    cancelButtonColor: '#666',
                    confirmButtonText: 'Yes, delete my account'
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.href = '${pageContext.request.contextPath}/profile/delete';
                    }
                });
            });
        }

        // Edit feedback buttons
        const editFeedbackBtns = document.querySelectorAll('.edit-feedback-btn');
        editFeedbackBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                const feedbackId = btn.getAttribute('data-feedback-id');
                window.location.href = `${pageContext.request.contextPath}/feedback/edit?feedbackId=${feedbackId}`;
            });
        });

        // Delete feedback buttons
        const deleteFeedbackBtns = document.querySelectorAll('.delete-feedback-btn');
        deleteFeedbackBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                const feedbackId = btn.getAttribute('data-feedback-id');

                Swal.fire({
                    title: 'Are you sure?',
                    text: "This will permanently delete your feedback!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#8B0000',
                    cancelButtonColor: '#666',
                    confirmButtonText: 'Yes, delete it'
                }).then((result) => {
                    if (result.isConfirmed) {
                        const form = document.createElement('form');
                        form.method = 'POST';
                        form.action = `${pageContext.request.contextPath}/feedback/delete`;
                        const input = document.createElement('input');
                        input.type = 'hidden';
                        input.name = 'feedbackId';
                        input.value = feedbackId;
                        form.appendChild(input);
                        document.body.appendChild(form);
                        form.submit();
                    }
                });
            });
        });

        // Reservation delete confirmation
        const deleteReservationBtns = document.querySelectorAll('.reservation-card .delete-btn');
        deleteReservationBtns.forEach(btn => {
            btn.addEventListener('click', (e) => {
                e.preventDefault();
                const url = btn.getAttribute('href');

                Swal.fire({
                    title: 'Cancel Reservation?',
                    text: "Are you sure you want to cancel this reservation?",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#8B0000',
                    cancelButtonColor: '#666',
                    confirmButtonText: 'Yes, cancel it'
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.href = url;
                    }
                });
            });
        });

        <c:if test="${not empty success}">
        Swal.fire({
            icon: 'success',
            title: 'Success',
            text: '${success}',
            confirmButtonColor: '#8B0000'
        });
        </c:if>

        <c:if test="${not empty error}">
        Swal.fire({
            icon: 'error',
            title: 'Error',
            text: '${error}',
            confirmButtonColor: '#8B0000'
        });
        </c:if>
    });
</script>

<style>
    .swal2-font {
        font-family: 'JI Burrito', sans-serif !important;
        font-size: 1.2rem !important;
    }
    .swal2-html-container {
        font-family: 'Shannon Extra Bold Regular', sans-serif !important;
        font-size: 1.2rem !important;
    }
</style>
</body>
</html>