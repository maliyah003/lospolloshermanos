<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/Favicon.png">
    <title>Edit Table - Los Pollos Hermanos</title>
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
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .form-container {
            background: #FFFFFF;
            border: 2px solid #8B0000;
            border-radius: 8px;
            padding: 2rem;
            max-width: 500px;
            margin: 2rem auto;
        }
        .form-container label {
            display: block;
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1.1rem;
            color: #8B0000;
            margin-bottom: 0.5rem;
        }
        .form-container input, .form-container select {
            width: 100%;
            padding: 0.75rem;
            margin-bottom: 1rem;
            border: 2px solid #8B0000;
            border-radius: 8px;
            font-family: 'Shannon Extra Bold', sans-serif;
            font-size: 1rem;
            color: #8B0000;
        }
        .form-container button {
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
        .form-container button:hover {
            background: #2979d8;
        }
        .error-message {
            color: #F44336;
            text-align: center;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>
<div class="my-40"></div>
<div class="form-container">
    <h2 class="text-2xl font-bold text-maroon text-center mb-6">Edit Table #${table.tableNumber}</h2>
    <c:if test="${not empty error}">
        <p class="error-message">${error}</p>
    </c:if>
    <form action="${pageContext.request.contextPath}/tables/edit" method="post">
        <input type="hidden" name="tableNumber" value="${table.tableNumber}">
        <label for="capacity">Capacity</label>
        <input type="number" id="capacity" name="capacity" value="${table.capacity}" required>
        <label for="status">Status</label>
        <select id="status" name="status" required>
            <option value="Available" ${table.status == 'Available' ? 'selected' : ''}>Available</option>
            <option value="Reserved" ${table.status == 'Reserved' ? 'selected' : ''}>Reserved</option>
            <option value="Occupied" ${table.status == 'Occupied' ? 'selected' : ''}>Occupied</option>
        </select>
        <label for="location">Location</label>
        <select id="location" name="location" required>
            <option value="Indoor" ${table.location == 'Indoor' ? 'selected' : ''}>Indoor</option>
            <option value="Outdoor" ${table.location == 'Outdoor' ? 'selected' : ''}>Outdoor</option>
            <option value="Private Room" ${table.location == 'Private Room' ? 'selected' : ''}>Private Room</option>
        </select>
        <button type="submit">Update Table</button>
    </form>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>

<script>
    tailwind.config = { theme: { extend: { colors: { 'yellow': '#FFC107', 'blue': '#2979d8', 'maroon': '#8B0000' } } } }
</script>
</body>
</html>