<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/Favicon.png">
    <title>Los Pollos Hermanos - Admin Panel</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        @font-face {
            font-family: 'JI Burrito';
            src: url('${pageContext.request.contextPath}/fonts/JI Burrito.ttf') format('truetype');
        }
        @font-face {
            font-family: 'Shannon Extra Bold';
            src: url('${pageContext.request.contextPath}/fonts/Shannon Extra Bold Regular.ttf') format('truetype');
        }
        body {
            font-family: 'Shannon Extra Bold', sans-serif;
            background: linear-gradient(to bottom, #FFC107, #ffd54f);
            margin: 0;
            padding: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }
        .header-bar {
            background: #2979d8;
            padding: 0.5rem 0;
            height: 90px;
            position: relative;
        }
        .sidebar {
            background: #FFFFFF;
            border: 2px solid #8B0000;
            width: 200px;
            height: calc(60vh - 70px);
            position: fixed;
            top: 250px;
            left: 5px;
            padding: 1rem;
            border-radius: 10px;
        }
        .sidebar button {
            width: 100%;
            padding: 0.75rem;
            margin-bottom: 0.5rem;
            background: #FFFFFF;
            border: 2px solid #8B0000;
            border-radius: 8px;
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1.1rem;
            color: #8B0000;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .sidebar button:hover {
            background: #8B0000;
            color: #FFFFFF;
        }
        .sidebar button.active {
            background: #8B0000;
            color: #FFFFFF;
        }
        .main-content {
            margin-left: 200px;
            padding: 2rem;
            flex-grow: 1;
        }
        .zigzag {
            width: 120px;
            height: 12px;
            background: linear-gradient(45deg, transparent 45%, #8B0000 45%, #8B0000 55%, transparent 55%),
            linear-gradient(-45deg, transparent 45%, #8B0000 45%, #8B0000 55%, transparent 55%);
            background-size: 24px 24px;
            margin: 0 auto;
        }
        .section-title {
            font-family: 'JI Burrito', sans-serif;
            font-size: 2.5rem;
            color: #8B0000;
            text-align: center;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
        }
        .reservation-card, .table-card, .user-card, .admin-card, .feedback-card {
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
        .reservation-card:hover, .table-card:hover, .user-card:hover, .admin-card:hover, .feedback-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
        .reservation-details, .table-details, .user-details, .admin-details, .feedback-details {
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1.1rem;
            color: #8B0000;
        }
        .action-btn {
            padding: 6px 16px;
            border-radius: 8px;
            transition: all 0.3s ease;
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1rem;
            cursor: pointer;
        }
        .edit-btn {
            background: #2979d8;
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
            background: #2979d8;
        }
        .search-bar {
            width: 100%;
            max-width: 400px;
            padding: 0.75rem;
            margin-bottom: 1.5rem;
            border: 2px solid #8B0000;
            border-radius: 8px;
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1rem;
            color: #8B0000;
        }
        .add-table-form, .add-admin-form, .edit-feedback-form {
            background: #FFFFFF;
            border: 2px solid #8B0000;
            border-radius: 8px;
            padding: 2rem;
            max-width: 500px;
            margin: 0 auto;
        }
        .add-table-form label, .add-admin-form label, .edit-feedback-form label {
            display: block;
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1.1rem;
            color: #8B0000;
            margin-bottom: 0.5rem;
        }
        .add-table-form input, .add-table-form select, .add-admin-form input, .add-admin-form select, .edit-feedback-form input, .edit-feedback-form textarea, .edit-feedback-form select {
            width: 100%;
            padding: 0.75rem;
            margin-bottom: 1rem;
            border: 2px solid #8B0000;
            border-radius: 8px;
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1rem;
            color: #8B0000;
        }
        .add-table-form button, .add-admin-form button, .edit-feedback-form button {
            width: 100%;
            padding: 0.75rem;
            background: #8B0000;
            border: none;
            border-radius: 8px;
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1.1rem;
            color: #FFFFFF;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .add-table-form button:hover, .add-admin-form button:hover, .edit-feedback-form button:hover {
            background: #2979d8;
        }
        .error-message {
            color: #F44336;
            text-align: center;
            margin-bottom: 1rem;
        }
        .fade-in {
            animation: fadeIn 1s ease-in forwards;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body class="text-black">
<jsp:include page="header.jsp"/>

<div class="sidebar">
    <button id="reservations-btn" class="active">Reservations</button>
    <button id="tables-btn">Tables</button>
    <button id="add-table-btn">Add Table</button>
    <button id="feedback-btn">Feedbacks</button>
    <button id="add-item">Add Item</button>
    <button id="menu">Menu</button>
    <button id="users-btn">Users</button>
    <button id="admin-btn">Admin</button>
</div>

<div class="main-content">
    <div class="my-20"></div>
    <div id="reservations-section">
        <div class="text-center mb-12">
            <div class="zigzag mb-6"></div>
            <h2 class="section-title">Current Reservations</h2>
            <div class="zigzag mt-6"></div>
        </div>
        <div class="bg-white p-8 rounded-xl shadow-lg border border-maroon max-w-4xl mx-auto">
            <input type="text" id="searchInput" placeholder="Search by name..." class="search-bar">
            <c:if test="${not empty reservations}">
                <ul id="reservationList" class="space-y-6">
                    <c:forEach var="reservation" items="${reservations}" varStatus="loop">
                        <c:if test="${reservation != null}">
                            <li class="reservation-card" data-name="${fn:toLowerCase(reservation.name)}">
                                <span class="reservation-details">
                                    ${reservation.name} - ${reservation.date} at
                                    <c:set var="hour" value="${fn:substringBefore(reservation.time, ':')}" />
                                    <c:set var="minute" value="${fn:substringAfter(reservation.time, ':')}" />
                                    <c:set var="hourNum" value="${hour}" />
                                    <c:set var="displayHour" value="${hourNum > 12 ? hourNum - 12 : (hourNum == 0 ? 12 : hourNum)}" />
                                    <c:set var="period" value="${hourNum < 12 ? 'AM' : 'PM'}" />
                                    ${displayHour}:${minute} ${period} (Party of ${reservation.partySize})
                                </span>
                                <div class="space-x-4">
                                    <a href="${pageContext.request.contextPath}/reservations/edit?index=${loop.index}" class="action-btn edit-btn">Edit</a>
                                    <a href="${pageContext.request.contextPath}/reservations/delete?index=${loop.index}" class="action-btn delete-btn" data-index="${loop.index}">Cancel</a>
                                </div>
                            </li>
                        </c:if>
                    </c:forEach>
                </ul>
            </c:if>
            <c:if test="${empty reservations}">
                <p id="noReservations" class="text-center text-maroon text-xl">No reservations yet.</p>
            </c:if>
        </div>
    </div>

    <div id="tables-section" style="display: none;">
        <div class="text-center mb-12">
            <div class="zigzag mb-6"></div>
            <h2 class="section-title">Current Tables</h2>
            <div class="zigzag mt-6"></div>
        </div>
        <div class="bg-white p-8 rounded-xl shadow-lg border border-maroon max-w-4xl mx-auto">
            <input type="text" id="tableSearchInput" placeholder="Search by table number..." class="search-bar">
            <ul id="tableList" class="space-y-6">
                <c:forEach var="table" items="${tables}">
                    <li class="table-card" data-table-number="${table.tableNumber}">
                        <span class="table-details">
                            Table ${table.tableNumber} - Capacity: ${table.capacity}, Status: ${table.status}, Location: ${table.location}
                        </span>
                        <div class="space-x-4">
                            <a href="${pageContext.request.contextPath}/tables/edit?tableNumber=${table.tableNumber}" class="action-btn edit-btn">Edit</a>
                            <a href="${pageContext.request.contextPath}/tables/delete?tableNumber=${table.tableNumber}" class="action-btn delete-btn">Delete</a>
                        </div>
                    </li>
                </c:forEach>
            </ul>
            <p id="noTables" class="text-center text-maroon text-xl" style="display: ${empty tables ? 'block' : 'none'}">No tables yet.</p>
        </div>
    </div>

    <div id="add-table-section" style="display: none;">
        <div class="text-center mb-12">
            <div class="zigzag mb-6"></div>
            <h2 class="section-title">Add New Table</h2>
            <div class="zigzag mt-6"></div>
        </div>
        <div class="add-table-form">
            <c:if test="${not empty error}">
                <p class="error-message">${error}</p>
            </c:if>
            <form action="${pageContext.request.contextPath}/tables" method="post">
                <label for="table-number">Table Number</label>
                <input type="number" id="table-number" name="tableNumber" placeholder="Enter table number" required>
                <label for="table-capacity">Capacity</label>
                <input type="number" id="table-capacity" name="capacity" placeholder="Enter capacity" required>
                <label for="table-status">Status</label>
                <select id="table-status" name="status" required>
                    <option value="Available">Available</option>
                    <option value="Reserved">Reserved</option>
                    <option value="Occupied">Occupied</option>
                </select>
                <label for="table-location">Location</label>
                <select id="table-location" name="location" required>
                    <option value="Indoor">Indoor</option>
                    <option value="Outdoor">Outdoor</option>
                    <option value="Private Room">Private Room</option>
                </select>
                <button type="submit">Add Table</button>
            </form>
        </div>
    </div>

    <div id="feedback-section" style="display: none;">
        <div class="text-center mb-12">
            <div class="zigzag mb-6"></div>
            <h2 class="section-title">Feedbacks</h2>
            <div class="zigzag mt-6"></div>
        </div>
        <div class="bg-white p-8 rounded-xl shadow-lg border border-maroon max-w-4xl mx-auto">
            <input type="text" id="feedbackSearchInput" placeholder="Search by username or comment..." class="search-bar">
            <c:if test="${not empty feedbacks}">
                <ul id="feedbackList" class="space-y-6">
                    <c:forEach var="feedback" items="${feedbacks}" varStatus="loop">
                        <li class="feedback-card" data-search="${fn:toLowerCase(feedback.username)} ${fn:toLowerCase(feedback.comment)}">
                            <div class="feedback-details">
                                <div class="font-bold mb-2">${feedback.username}</div>
                                <div>${feedback.comment}</div>
                                <div class="text-sm text-gray-600 mt-2">Rating: ${feedback.rating}/5 - ${feedback.date}</div>
                            </div>
                            <div class="space-x-4">
                                <button class="action-btn edit-btn edit-feedback-btn" data-index="${loop.index}" data-username="${feedback.username}" data-comment="${feedback.comment}" data-rating="${feedback.rating}">Edit</button>
                                <a href="${pageContext.request.contextPath}/feedback/delete?index=${loop.index}" class="action-btn delete-btn">Delete</a>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </c:if>
            <c:if test="${empty feedbacks}">
                <p id="noFeedbacks" class="text-center text-maroon text-xl">No feedbacks yet.</p>
            </c:if>
        </div>
    </div>

    <div id="add-item-section" style="display: none;">
        <div class="text-center mb-12">
            <div class="zigzag mb-6"></div>
            <h2 class="section-title">Add Menu Item</h2>
            <div class="zigzag mt-6"></div>
        </div>
        <div class="add-table-form">
            <form action="${pageContext.request.contextPath}/menu/add" method="post">
                <label for="item-name">Item Name</label>
                <input type="text" id="item-name" name="name" placeholder="Enter item name" required>
                <label for="item-price">Price</label>
                <input type="number" id="item-price" name="price" step="0.01" placeholder="Enter price" required>
                <label for="item-category">Category</label>
                <select id="item-category" name="category" required>
                    <option value="Appetizer">Appetizer</option>
                    <option value="Main Course">Main Course</option>
                    <option value="Dessert">Dessert</option>
                    <option value="Beverage">Beverage</option>
                </select>
                <button type="submit">Add Item</button>
            </form>
        </div>
    </div>

    <div id="menu-section" style="display: none;">
        <div class="text-center mb-12">
            <div class="zigzag mb-6"></div>
            <h2 class="section-title">Menu Items</h2>
            <div class="zigzag mt-6"></div>
        </div>
        <div class="bg-white p-8 rounded-xl shadow-lg border border-maroon max-w-4xl mx-auto">
            <p class="text-center text-maroon text-xl">Menu section under development.</p>
        </div>
    </div>

    <div id="users-section" style="display: none;">
        <div class="text-center mb-12">
            <div class="zigzag mb-6"></div>
            <h2 class="section-title">Users Settings</h2>
            <div class="zigzag mt-6"></div>
        </div>
        <div class="bg-white p-8 rounded-xl shadow-lg border border-maroon max-w-4xl mx-auto">
            <input type="text" id="userSearchInput" placeholder="Search by username or name..." class="search-bar">
            <c:if test="${not empty users}">
                <ul id="userList" class="space-y-6">
                    <c:forEach var="user" items="${users}">
                        <li class="user-card" data-search="${fn:toLowerCase(user.username)} ${fn:toLowerCase(user.fullName)}">
                            <span class="user-details">
                                ${user.fullName} (${user.username})
                            </span>
                            <div class="space-x-4">
                                <a href="${pageContext.request.contextPath}/users/edit?username=${user.username}" class="action-btn edit-btn">Edit</a>
                                <a href="${pageContext.request.contextPath}/users/delete?username=${user.username}" class="action-btn delete-btn">Delete</a>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </c:if>
            <c:if test="${empty users}">
                <p id="noUsers" class="text-center text-maroon text-xl">No users found.</p>
            </c:if>
        </div>
    </div>

    <div id="admin-section" style="display: none;">
        <div class="text-center mb-12">
            <div class="zigzag mb-6"></div>
            <h2 class="section-title">Admin Settings</h2>
            <div class="zigzag mt-6"></div>
        </div>
        <div class="bg-white p-8 rounded-xl shadow-lg border border-maroon max-w-4xl mx-auto">
            <div class="mb-6">
                <a href="${pageContext.request.contextPath}/admin/register" class="action-btn edit-btn">Register New Admin</a>
            </div>
            <input type="text" id="adminSearchInput" placeholder="Search by username or name..." class="search-bar">
            <c:if test="${not empty admins}">
                <ul id="adminList" class="space-y-6">
                    <c:forEach var="admin" items="${admins}">
                        <li class="admin-card" data-search="${fn:toLowerCase(admin.username)} ${fn:toLowerCase(admin.fullName)}">
                            <span class="admin-details">
                                ${admin.fullName} (${admin.username}) - Role: ${admin.role}
                            </span>
                            <div class="space-x-4">
                                <a href="${pageContext.request.contextPath}/admin/edit?username=${admin.username}" class="action-btn edit-btn">Edit</a>
                                <a href="${pageContext.request.contextPath}/admin/delete?username=${admin.username}" class="action-btn delete-btn">Delete</a>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </c:if>
            <c:if test="${empty admins}">
                <p id="noAdmins" class="text-center text-maroon text-xl">No admins found.</p>
            </c:if>
        </div>
    </div>
</div>

<!-- Feedback Edit Modal Template (Hidden) -->
<div id="edit-feedback-modal-template" class="hidden">
    <form id="edit-feedback-form" class="edit-feedback-form">
        <input type="hidden" id="feedback-index" name="index" value="">
        <div>
            <label for="feedback-username">Username</label>
            <input type="text" id="feedback-username" name="username" readonly>
        </div>
        <div>
            <label for="feedback-comment">Comment</label>
            <textarea id="feedback-comment" name="comment" rows="4" required></textarea>
        </div>
        <div>
            <label for="feedback-rating">Rating</label>
            <select id="feedback-rating" name="rating" required>
                <option value="5">5 - Excellent</option>
                <option value="4">4 - Very Good</option>
                <option value="3">3 - Good</option>
                <option value="2">2 - Fair</option>
                <option value="1">1 - Poor</option>
            </select>
        </div>
        <button type="submit">Update Feedback</button>
    </form>
</div>

<script>
    tailwind.config = { theme: { extend: { colors: { 'yellow': '#FFC107', 'blue': '#2979d8', 'maroon': '#8B0000' } } } }

    const sections = {
        'reservations-btn': 'reservations-section',
        'tables-btn': 'tables-section',
        'add-table-btn': 'add-table-section',
        'feedback-btn': 'feedback-section',
        'add-item': 'add-item-section',
        'menu': 'menu-section',
        'users-btn': 'users-section',
        'admin-btn': 'admin-section'
    };

    Object.keys(sections).forEach(btnId => {
        const btn = document.getElementById(btnId);
        btn.addEventListener('click', () => {
            Object.values(sections).forEach(sectionId => {
                document.getElementById(sectionId).style.display = 'none';
            });
            document.getElementById(sections[btnId]).style.display = 'block';
            document.querySelectorAll('.sidebar button').forEach(button => {
                button.classList.remove('active');
            });
            btn.classList.add('active');
        });
    });

    document.addEventListener('DOMContentLoaded', () => {
        // Reservations search
        const searchInput = document.getElementById('searchInput');
        const reservationList = document.getElementById('reservationList');
        const reservationItems = reservationList ? Array.from(reservationList.getElementsByTagName('li')) : [];

        searchInput.addEventListener('input', () => {
            const searchTerm = searchInput.value.toLowerCase();
            reservationItems.forEach(item => {
                const name = item.getAttribute('data-name');
                item.style.display = name.includes(searchTerm) ? 'flex' : 'none';
            });
            document.getElementById('noReservations').style.display = reservationItems.every(item => item.style.display === 'none') && reservationItems.length > 0 ? 'block' : 'none';
        });

        // Tables search
        const tableSearchInput = document.getElementById('tableSearchInput');
        const tableList = document.getElementById('tableList');
        const tableItems = tableList ? Array.from(tableList.getElementsByTagName('li')) : [];

        tableSearchInput.addEventListener('input', () => {
            const searchTerm = tableSearchInput.value.toLowerCase();
            tableItems.forEach(item => {
                const tableNumber = item.getAttribute('data-table-number');
                item.style.display = tableNumber.includes(searchTerm) ? 'flex' : 'none';
            });
            document.getElementById('noTables').style.display = tableItems.every(item => item.style.display === 'none') && tableItems.length > 0 ? 'block' : 'none';
        });

        // Users search
        const userSearchInput = document.getElementById('userSearchInput');
        const userList = document.getElementById('userList');
        const userItems = userList ? Array.from(userList.getElementsByTagName('li')) : [];

        userSearchInput.addEventListener('input', () => {
            const searchTerm = userSearchInput.value.toLowerCase();
            userItems.forEach(item => {
                const searchData = item.getAttribute('data-search');
                item.style.display = searchData.includes(searchTerm) ? 'flex' : 'none';
            });
            document.getElementById('noUsers').style.display = userItems.every(item => item.style.display === 'none') && userItems.length > 0 ? 'block' : 'none';
        });

        // Admins search
        const adminSearchInput = document.getElementById('adminSearchInput');
        const adminList = document.getElementById('adminList');
        const adminItems = adminList ? Array.from(adminList.getElementsByTagName('li')) : [];

        adminSearchInput.addEventListener('input', () => {
            const searchTerm = adminSearchInput.value.toLowerCase();
            adminItems.forEach(item => {
                const searchData = item.getAttribute('data-search');
                item.style.display = searchData.includes(searchTerm) ? 'flex' : 'none';
            });
            document.getElementById('noAdmins').style.display = adminItems.every(item => item.style.display === 'none') && adminItems.length > 0 ? 'block' : 'none';
        });

        // Feedback search
        const feedbackSearchInput = document.getElementById('feedbackSearchInput');
        const feedbackList = document.getElementById('feedbackList');
        const feedbackItems = feedbackList ? Array.from(feedbackList.getElementsByTagName('li')) : [];

        feedbackSearchInput.addEventListener('input', () => {
            const searchTerm = feedbackSearchInput.value.toLowerCase();
            feedbackItems.forEach(item => {
                const searchData = item.getAttribute('data-search');
                item.style.display = searchData.includes(searchTerm) ? 'flex' : 'none';
            });
            document.getElementById('noFeedbacks').style.display = feedbackItems.every(item => item.style.display === 'none') && feedbackItems.length > 0 ? 'block' : 'none';
        });

        // Edit feedback buttons
        const editFeedbackBtns = document.querySelectorAll('.edit-feedback-btn');
        editFeedbackBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                const index = btn.getAttribute('data-index');
                const username = btn.getAttribute('data-username');
                const comment = btn.getAttribute('data-comment');
                const rating = btn.getAttribute('data-rating');

                const modalTemplate = document.getElementById('edit-feedback-modal-template').innerHTML;
                Swal.fire({
                    title: 'Edit Feedback',
                    html: modalTemplate,
                    showCancelButton: true,
                    confirmButtonColor: '#8B0000',
                    cancelButtonColor: '#2979d8',
                    confirmButtonText: 'Update',
                    didOpen: () => {
                        Swal.getPopup().querySelector('#feedback-index').value = index;
                        Swal.getPopup().querySelector('#feedback-username').value = username;
                        Swal.getPopup().querySelector('#feedback-comment').value = comment;
                        Swal.getPopup().querySelector('#feedback-rating').value = rating;
                    },
                    preConfirm: () => {
                        const username = Swal.getPopup().querySelector('#feedback-username').value;
                        const comment = Swal.getPopup().querySelector('#feedback-comment').value;
                        const rating = Swal.getPopup().querySelector('#feedback-rating').value;
                        const index = Swal.getPopup().querySelector('#feedback-index').value;

                        if (!comment) {
                            Swal.showValidationMessage('Please fill all required fields');
                            return false;
                        }

                        return { username, comment, rating, index };
                    }
                }).then((result) => {
                    if (result.isConfirmed) {
                        const formData = new FormData();
                        formData.append('username', result.value.username);
                        formData.append('title', result.value.username);
                        formData.append('comment', result.value.comment);
                        formData.append('rating', result.value.rating);
                        formData.append('index', result.value.index);

                        fetch('${pageContext.request.contextPath}/feedback/edit', {
                            method: 'POST',
                            body: formData
                        })
                            .then(response => {
                                if (response.ok) {
                                    Swal.fire({
                                        title: 'Success!',
                                        text: 'Feedback has been updated.',
                                        icon: 'success',
                                        confirmButtonColor: '#8B0000'
                                    }).then(() => {
                                        window.location.reload();
                                    });
                                } else {
                                    throw new Error('Failed to update feedback');
                                }
                            })
                            .catch(error => {
                                Swal.fire({
                                    title: 'Error!',
                                    text: error.message,
                                    icon: 'error',
                                    confirmButtonColor: '#8B0000'
                                });
                            });
                    }
                });
            });
        });

        // Delete confirmation for all delete buttons
        const deleteButtons = document.querySelectorAll('.delete-btn');
        deleteButtons.forEach(button => {
            button.addEventListener('click', (e) => {
                e.preventDefault();
                const url = button.getAttribute('href');
                Swal.fire({
                    title: 'Are you sure?',
                    text: "This action cannot be undone!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#8B0000',
                    cancelButtonColor: '#2979d8',
                    confirmButtonText: 'Yes, delete it!'
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.href = url;
                    }
                });
            });
        });

        // Display success/error messages
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('success')) {
            Swal.fire({
                icon: 'success',
                title: 'Success',
                text: urlParams.get('success').replace(/\+/g, ' '),
                confirmButtonColor: '#8B0000'
            });
        }
        if (urlParams.get('error')) {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: urlParams.get('error').replace(/\+/g, ' '),
                confirmButtonColor: '#8B0000'
            });
        }
    });
</script>
<style>
    .swal2-font {
        font-family: 'JI Burrito', sans-serif !important;
        font-size: 1.2rem !important;
    }
    .swal2-html-container {
        font-family: 'Shannon Extra Bold', sans-serif !important;
        font-size: 1.2rem !important;
    }
</style>
</body>
</html>