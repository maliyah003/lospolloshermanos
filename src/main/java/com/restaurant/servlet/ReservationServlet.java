package com.restaurant.servlet;

import com.restaurant.model.Reservation;
import com.restaurant.service.ReservationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/reservations/*")
public class ReservationServlet extends HttpServlet {
    private final ReservationService reservationService = new ReservationService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pathInfo = request.getPathInfo();

        if (pathInfo == null || pathInfo.equals("/")) {
            // Display all reservations
            List<Reservation> reservations = reservationService.getAllReservations();
            request.setAttribute("reservations", reservations);
            request.getRequestDispatcher("/WEB-INF/views/reservations.jsp").forward(request, response);
        } else if (pathInfo.startsWith("/edit")) {
            // Handle edit form
            String indexStr = request.getParameter("index");
            try {
                int index = Integer.parseInt(indexStr);
                List<Reservation> reservations = reservationService.getAllReservations();
                if (index >= 0 && index < reservations.size()) {
                    Reservation reservation = reservations.get(index);
                    request.setAttribute("reservation", reservation);
                    request.setAttribute("index", index);
                    request.getRequestDispatcher("/WEB-INF/views/edit.jsp").forward(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/reservations");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/reservations");
            }
        } else if (pathInfo.startsWith("/delete")) {
            // Handle delete
            String indexStr = request.getParameter("index");
            try {
                int index = Integer.parseInt(indexStr);
                reservationService.deleteReservation(index);
                response.sendRedirect(request.getContextPath() + "/reservations");
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/reservations");
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pathInfo = request.getPathInfo();

        if (pathInfo == null || pathInfo.equals("/")) {
            // Handle new reservation
            String name = request.getParameter("name");
            String date = request.getParameter("date");
            String time = request.getParameter("time");
            int partySize = Integer.parseInt(request.getParameter("partySize"));

            Reservation reservation = new Reservation(name, date, time, partySize);
            reservationService.addReservation(reservation);
            response.sendRedirect(request.getContextPath() + "/reservations");
        } else if (pathInfo.startsWith("/edit")) {
            // Handle edit submission
            String indexStr = request.getParameter("index");
            String name = request.getParameter("name");
            String date = request.getParameter("date");
            String time = request.getParameter("time");
            int partySize = Integer.parseInt(request.getParameter("partySize"));

            try {
                int index = Integer.parseInt(indexStr);
                Reservation updatedReservation = new Reservation(name, date, time, partySize);
                reservationService.updateReservation(index, updatedReservation);
                response.sendRedirect(request.getContextPath() + "/reservations");
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/reservations");
            }
        }
    }
}