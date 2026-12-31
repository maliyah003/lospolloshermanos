package com.restaurant.servlet;

import com.restaurant.model.Reservation;
import com.restaurant.model.Table;
import com.restaurant.model.User;
import com.restaurant.service.ReservationService;
import com.restaurant.service.TableService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

@WebServlet("/reservations/*")
public class ReservationServlet extends HttpServlet {
    private final ReservationService reservationService = ReservationService.getInstance();
    private final TableService tableService = TableService.getInstance();

    private static final DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    // Admins can change any booking, customers only their own
    private static boolean canChange(HttpSession session, Reservation reservation) {
        if ("admin".equals(session.getAttribute("userType"))) {
            return true;
        }
        User user = (User) session.getAttribute("user");
        return user != null && user.getUsername().equals(reservation.getUsername());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String pathInfo = request.getPathInfo();
        boolean isAdmin = "admin".equals(session.getAttribute("userType"));

        try {
            if (pathInfo == null || "/".equals(pathInfo)) {
                Reservation[] reservations = reservationService.getAllReservations();
                request.setAttribute("reservations", reservations != null ? reservations : new Reservation[0]);
                request.getRequestDispatcher("/WEB-INF/views/reservations.jsp").forward(request, response);
            } else if (pathInfo.startsWith("/edit")) {
                String indexStr = request.getParameter("index");
                if (indexStr == null || indexStr.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing index parameter");
                    return;
                }
                try {
                    int index = Integer.parseInt(indexStr);
                    Reservation[] reservations = reservationService.getAllReservations();
                    if (reservations == null || index < 0 || index >= reservations.length || reservations[index] == null) {
                        response.sendRedirect(request.getContextPath() + (isAdmin ? "/admin" : "/reserve"));
                        return;
                    }
                    if (!canChange(session, reservations[index])) {
                        response.sendRedirect(request.getContextPath() + "/login");
                        return;
                    }
                    request.setAttribute("reservation", reservations[index]);
                    request.setAttribute("index", index);
                    request.getRequestDispatcher("/WEB-INF/views/edit.jsp").forward(request, response);
                } catch (NumberFormatException e) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid index format");
                }
            } else if (pathInfo.startsWith("/delete")) {
                String indexStr = request.getParameter("index");
                if (indexStr == null || indexStr.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing index parameter");
                    return;
                }
                try {
                    int index = Integer.parseInt(indexStr);
                    Reservation[] reservations = reservationService.getAllReservations();
                    if (reservations == null || index < 0 || index >= reservations.length || reservations[index] == null) {
                        response.sendRedirect(request.getContextPath() + (isAdmin ? "/admin" : "/profile"));
                        return;
                    }
                    if (!canChange(session, reservations[index])) {
                        response.sendRedirect(request.getContextPath() + "/login");
                        return;
                    }
                    reservationService.deleteReservation(index);
                    tableService.cancelReservation(reservations[index]);
                    response.sendRedirect(request.getContextPath() + (isAdmin ? "/admin?success=Reservation+cancelled+successfully" : "/profile?success=Reservation+cancelled+successfully"));
                } catch (NumberFormatException e) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid index format");
                }
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid path");
            }
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An unexpected error occurred");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String pathInfo = request.getPathInfo();
        boolean isAdmin = "admin".equals(session.getAttribute("userType"));

        if (pathInfo == null || pathInfo.equals("/")) {
            try {
                String name = request.getParameter("name");
                String date = request.getParameter("date");
                String time = request.getParameter("time");
                String partySizeStr = request.getParameter("partySize");
                String tableNumberStr = request.getParameter("tableNumber");

                if (name == null || date == null || time == null || partySizeStr == null || tableNumberStr == null) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing required parameters");
                    return;
                }

                int partySize = Integer.parseInt(partySizeStr);
                if (partySize < 1) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Party size must be at least 1");
                    return;
                }

                // Get the logged-in user's username
                String username = null;
                if (session.getAttribute("user") != null) {
                    User user = (User) session.getAttribute("user");
                    username = user.getUsername();
                    // Ensure the name matches the user's fullName
                    name = user.getFullName();
                }

                String normalizedTime = LocalTime.parse(time, DateTimeFormatter.ofPattern("hh:mm a")).format(DateTimeFormatter.ofPattern("HH:mm"));
                Reservation reservation = new Reservation(name, date, normalizedTime, partySize, username);

                int tableNumber = Integer.parseInt(tableNumberStr);
                if (!tableService.reserveTable(tableNumber, reservation)) {
                    request.setAttribute("error", "Failed to reserve the selected table");
                    request.getRequestDispatcher("/reserve").forward(request, response);
                    return;
                }

                reservationService.addReservation(reservation);
                response.sendRedirect(request.getContextPath() + (isAdmin ? "/admin?success=Reservation+confirmed+successfully" : "/profile?success=Reservation+confirmed+successfully"));
            } catch (Exception e) {
                request.setAttribute("error", "Server error: " + e.getMessage());
                request.getRequestDispatcher("/reserve").forward(request, response);
            }
        } else if (pathInfo.startsWith("/edit")) {
            try {
                String indexStr = request.getParameter("index");
                String name = request.getParameter("name");
                String date = request.getParameter("date");
                String time = request.getParameter("time");
                String partySizeStr = request.getParameter("partySize");

                if (indexStr == null || name == null || date == null || time == null || partySizeStr == null) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing required parameters");
                    return;
                }

                int index = Integer.parseInt(indexStr);
                int partySize = Integer.parseInt(partySizeStr);
                if (partySize < 1) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Party size must be at least 1");
                    return;
                }

                Reservation[] reservations = reservationService.getAllReservations();
                if (reservations == null || index < 0 || index >= reservations.length) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid index");
                    return;
                }

                if (!canChange(session, reservations[index])) {
                    response.sendRedirect(request.getContextPath() + "/login");
                    return;
                }

                // The booking stays with the customer who made it, even when an admin edits it
                String username = reservations[index].getUsername();
                if (session.getAttribute("user") != null) {
                    User user = (User) session.getAttribute("user");
                    name = user.getFullName();
                }

                String normalizedTime = LocalTime.parse(time, DateTimeFormatter.ofPattern("hh:mm a")).format(DateTimeFormatter.ofPattern("HH:mm"));
                Reservation updatedReservation = new Reservation(name, date, normalizedTime, partySize, username);
                reservationService.updateReservation(index, updatedReservation);
                tableService.updateReservation(reservations[index], updatedReservation);
                response.sendRedirect(request.getContextPath() + (isAdmin ? "/admin?success=Reservation+updated+successfully" : "/profile?success=Reservation+updated+successfully"));
            } catch (Exception e) {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Server error: " + e.getMessage());
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid path");
        }
    }
}