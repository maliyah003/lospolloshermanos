<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/Favicon.png">
    <title>Los Pollos Hermanos - Tables</title>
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
        .table-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 2rem;
        }
        .table-card {
            background: rgba(255, 255, 255, 0.95);
            border: 4px solid #8B0000;
            border-radius: 20px;
            padding: 1.5rem;
            transition: transform 0.3s ease;
            position: relative;
            z-index: 3;
            text-align: center;
        }
        .table-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
        .table-number {
            font-family: 'JI Burrito', sans-serif;
            font-size: 2rem;
            color: #8B0000;
            margin-bottom: 0.5rem;
        }
        .table-info {
            font-family: 'Shannon Extra Bold Regular', sans-serif;
            font-size: 1.2rem;
            color: #333;
            margin-bottom: 1rem;
        }
        .status-available {
            color: #4CAF50;
            font-weight: bold;
        }
        .status-reserved {
            color: #FFC107;
            font-weight: bold;
        }
        .status-occupied {
            color: #F44336;
            font-weight: bold;
        }
        .status-maintenance {
            color: #9E9E9E;
            font-weight: bold;
        }
        .reserve-btn {
            font-family: 'JI Burrito', sans-serif;
            background: linear-gradient(45deg, #8B0000, #A52A2A);
            border: 2px solid #3977d6;
            padding: 10px 20px;
            font-size: 1.4rem;
            color: #FFC107;
            border-radius: 12px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
            position: relative;
            z-index: 4;
            width: 100%;
        }
        .reserve-btn:hover {
            background: linear-gradient(45deg, #3977d6, #0047AB);
            color: #FFFFFF;
            transform: scale(1.05);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.4);
        }
        .reserve-btn:disabled {
            background: #9E9E9E;
            color: #FFFFFF;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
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
            <h1 class="text-5xl font-bold text-yellow">Available Tables</h1>
            <div class="zigzag mt-6"></div>
        </div>

        <div class="bg-white p-8 rounded-3xl shadow-lg border-4 border-maroon max-w-6xl mx-auto fade-in">
            <div class="mb-8">
                <h2 class="text-3xl font-bold text-maroon text-center mb-4">Tables for Your Reservation</h2>
                <p class="text-lg text-center text-gray-700 mb-6">Based on your party size, date, and time</p>
            </div>

            <%@ page import="com.restaurant.service.TableService" %>
            <%@ page import="com.restaurant.model.Table" %>
            <%@ page import="java.time.LocalDateTime" %>
            <%@ page import="java.time.LocalTime" %>
            <%@ page import="java.time.format.DateTimeFormatter" %>
            <%@ page import="java.util.List" %>
            <%
                String fromReservation = request.getParameter("fromReservation");
                if ("true".equals(fromReservation)) {
                    String partySizeStr = request.getParameter("partySize");
                    String date = request.getParameter("date");
                    String time = request.getParameter("time");

                    if (partySizeStr != null && date != null && time != null) {
                        try {
                            int partySize = Integer.parseInt(partySizeStr);
                            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");
                            String normalizedTime = LocalTime.parse(time, DateTimeFormatter.ofPattern("hh:mm a")).format(DateTimeFormatter.ofPattern("HH:mm"));
                            LocalDateTime dateTime = LocalDateTime.parse(date + " " + normalizedTime, formatter);

                            TableService tableService = TableService.getInstance();
                            List<Table> filteredTables = tableService.getAvailableTablesForPartySizeAndTime(partySize, dateTime);
                            request.setAttribute("tables", filteredTables);
                            request.setAttribute("partySize", partySize);
                            request.setAttribute("date", date);
                            request.setAttribute("time", time);
                            request.setAttribute("name", request.getParameter("name"));
                        } catch (Exception e) {
                            request.setAttribute("error", "Invalid reservation parameters: " + e.getMessage());
                        }
                    } else {
                        request.setAttribute("error", "Missing required reservation parameters");
                    }
                } else {
                    response.sendRedirect(request.getContextPath() + "/index.jsp");
                    return;
                }
            %>

            <c:if test="${not empty error}">
                <p class="text-center text-xl text-red-600 my-12">${error}</p>
            </c:if>

            <c:if test="${not empty tables}">
                <div class="table-grid">
                    <c:forEach var="table" items="${tables}">
                        <div class="table-card">
                            <div class="table-number">Table #${table.tableNumber}</div>
                            <div class="table-info">Capacity: ${table.capacity} people</div>
                            <div class="table-info">Location: ${table.location}</div>
                            <div class="table-info">Status: <span class="status-${table.status.toLowerCase()}">${table.status}</span></div>
                            <c:choose>
                                <c:when test="${param.fromReservation == 'true' && table.status == 'Available'}">
                                    <form action="${pageContext.request.contextPath}/reservations" method="post">
                                        <input type="hidden" name="name" value="${param.name}">
                                        <input type="hidden" name="date" value="${param.date}">
                                        <input type="hidden" name="time" value="${param.time}">
                                        <input type="hidden" name="partySize" value="${param.partySize}">
                                        <input type="hidden" name="tableNumber" value="${table.tableNumber}">
                                        <button type="submit" class="reserve-btn mt-4">Confirm Reservation</button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <button class="reserve-btn mt-4" disabled>Unavailable</button>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </c:forEach>
                </div>
            </c:if>
            <c:if test="${empty tables && empty error}">
                <p class="text-center text-xl text-maroon my-12">No available tables found for your selection. Please try a different date or time.</p>
            </c:if>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>

<script>
    tailwind.config = { theme: { extend: { colors: { 'yellow': '#FFC107', 'blue': '#3977d6', 'maroon': '#8B0000' } } } }
</script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        const reserveForms = document.querySelectorAll("form[action$='/reservations']");

        reserveForms.forEach(form => {
            form.addEventListener("submit", function (e) {
                e.preventDefault();

                Swal.fire({
                    title: 'Confirm Reservation?',
                    text: "Are you sure you want to reserve this table?",
                    icon: 'question',
                    showCancelButton: true,
                    confirmButtonColor: '#3977d6',
                    cancelButtonColor: '#8B0000',
                    confirmButtonText: 'Yes, confirm it!',
                    customClass: {
                        popup: 'swal2-font',
                        htmlContainer: 'swal2-html-container'
                    }
                }).then((result) => {
                    if (result.isConfirmed) {
                        Swal.fire({
                            title: 'Reservation Confirmed!',
                            text: 'Your table has been reserved.',
                            icon: 'success',
                            confirmButtonColor: '#3977d6',
                            customClass: {
                                popup: 'swal2-font',
                                htmlContainer: 'swal2-html-container'
                            }
                        }).then(() => {
                            form.submit();
                        });
                    }
                });
            });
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