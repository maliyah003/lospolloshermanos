package com.restaurant.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import com.restaurant.model.Table;
import com.restaurant.service.TableService;
import com.restaurant.service.ReservationService;

@WebServlet(urlPatterns = {"/tables/*"})
@MultipartConfig
public class TableServlet extends HttpServlet {
    private final TableService tableService = TableService.getInstance();
    private final ReservationService reservationService = ReservationService.getInstance();

    private static boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && "admin".equals(session.getAttribute("userType"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();
        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");

        try {
            if (pathInfo != null && pathInfo.equals("/edit")) {
                String tableNumberStr = request.getParameter("tableNumber");
                if (tableNumberStr == null || tableNumberStr.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing table number");
                    return;
                }
                int tableNumber = Integer.parseInt(tableNumberStr);
                Table table = tableService.getTableByNumber(tableNumber);
                if (table == null) {
                    response.sendRedirect(request.getContextPath() + "/admin");
                    return;
                }
                request.setAttribute("table", table);
                request.getRequestDispatcher("/WEB-INF/views/editTable.jsp").forward(request, response);
            } else if (pathInfo != null && pathInfo.equals("/delete")) {
                String tableNumberStr = request.getParameter("tableNumber");
                if (tableNumberStr == null || tableNumberStr.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing table number");
                    return;
                }
                int tableNumber = Integer.parseInt(tableNumberStr);
                if (tableService.deleteTable(tableNumber)) {
                    response.sendRedirect(request.getContextPath() + "/admin");
                } else {
                    response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Failed to delete table");
                }
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid path");
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid table number format");
        } catch (Exception e) {
            System.err.println("Error in doGet: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Server error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();
        response.setContentType("text/html"); // Revert to HTML for standard form submission
        response.setCharacterEncoding("UTF-8");

        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                handleAddTable(request, response);
            } else if (pathInfo.startsWith("/edit")) {
                handleEditTable(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid path");
            }
        } catch (Exception e) {
            System.err.println("Error in doPost: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Server error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response); // Forward to error page if exists
        }
    }

    private void handleAddTable(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String tableNumberStr = request.getParameter("tableNumber");
        String capacityStr = request.getParameter("capacity");
        String status = request.getParameter("status");
        String location = request.getParameter("location");

        if (tableNumberStr == null || capacityStr == null || status == null || location == null ||
                tableNumberStr.trim().isEmpty() || capacityStr.trim().isEmpty() ||
                status.trim().isEmpty() || location.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("/WEB-INF/views/addTable.jsp").forward(request, response); // Assumes an addTable.jsp exists
            return;
        }

        try {
            int tableNumber = Integer.parseInt(tableNumberStr);
            int capacity = Integer.parseInt(capacityStr);

            if (tableService.getTableByNumber(tableNumber) != null) {
                request.setAttribute("error", "Table number already exists");
                request.getRequestDispatcher("/WEB-INF/views/addTable.jsp").forward(request, response);
                return;
            }

            Table newTable = new Table(tableNumber, capacity, status, location);
            if (tableService.addTable(newTable)) {
                response.sendRedirect(request.getContextPath() + "/admin"); // Redirect to /admin
            } else {
                request.setAttribute("error", "Failed to add table");
                request.getRequestDispatcher("/WEB-INF/views/addTable.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Table number and capacity must be numbers");
            request.getRequestDispatcher("/WEB-INF/views/addTable.jsp").forward(request, response);
        } catch (Exception e) {
            System.err.println("Error in handleAddTable: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Server error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/addTable.jsp").forward(request, response);
        }
    }

    private void handleEditTable(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String tableNumberStr = request.getParameter("tableNumber");
        String capacityStr = request.getParameter("capacity");
        String status = request.getParameter("status");
        String location = request.getParameter("location");

        if (tableNumberStr == null || capacityStr == null || status == null || location == null ||
                tableNumberStr.trim().isEmpty() || capacityStr.trim().isEmpty() ||
                status.trim().isEmpty() || location.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("/WEB-INF/views/editTable.jsp").forward(request, response);
            return;
        }

        try {
            int tableNumber = Integer.parseInt(tableNumberStr);
            int capacity = Integer.parseInt(capacityStr);

            Table existingTable = tableService.getTableByNumber(tableNumber);
            if (existingTable == null) {
                request.setAttribute("error", "Table not found");
                request.getRequestDispatcher("/WEB-INF/views/editTable.jsp").forward(request, response);
                return;
            }

            Table updatedTable = new Table(tableNumber, capacity, status, location);
            if ("Reserved".equals(status)) {
                // Keep the booking, otherwise the table would never be freed
                updatedTable.setReservation(existingTable.getReservation());
            }
            if (tableService.updateTable(updatedTable)) {
                response.sendRedirect(request.getContextPath() + "/admin"); // Redirect to /admin
            } else {
                request.setAttribute("error", "Failed to update table");
                request.getRequestDispatcher("/WEB-INF/views/editTable.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Table number and capacity must be numbers");
            request.getRequestDispatcher("/WEB-INF/views/editTable.jsp").forward(request, response);
        } catch (Exception e) {
            System.err.println("Error in handleEditTable: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Server error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/editTable.jsp").forward(request, response);
        }
    }
}