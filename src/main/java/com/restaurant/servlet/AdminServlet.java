package com.restaurant.servlet;

import com.restaurant.model.Admin;
import com.restaurant.model.Reservation;
import com.restaurant.model.User;
import com.restaurant.service.AdminService;
import com.restaurant.service.MenuService;
import com.restaurant.service.ReservationService;
import com.restaurant.service.TableService;
import com.restaurant.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet({"/admin/*", "/adminLogin", "/adminLogout"})
public class AdminServlet extends HttpServlet {
    private final ReservationService reservationService = ReservationService.getInstance();
    private final TableService tableService = TableService.getInstance();
    private final AdminService adminService = AdminService.getInstance();
    private final UserService userService = UserService.getInstance();

    @Override
    public void init() throws ServletException {
        super.init();
        // Initialize MenuService with ServletContext
        MenuService.getInstance(getServletContext());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userType"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();
        String servletPath = request.getServletPath();

        try {
            if ("/adminLogin".equals(servletPath)) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            } else if ("/adminLogout".equals(servletPath)) {
                if (session != null) {
                    session.invalidate();
                }
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            // Load all necessary data for admin.jsp
            Reservation[] reservations = reservationService.getAllReservations();
            List<com.restaurant.model.Table> tables = tableService.getAllTables();
            List<Admin> admins = adminService.getAllAdmins();
            List<User> users = userService.getAllUsers();

            // Set request attributes
            request.setAttribute("reservations", reservations != null ? reservations : new Reservation[0]);
            request.setAttribute("tables", tables != null ? tables : new ArrayList<>());
            request.setAttribute("admins", admins != null ? admins : new ArrayList<>());
            request.setAttribute("users", users != null ? users : new ArrayList<>());

            if (pathInfo == null || pathInfo.equals("/")) {
                request.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(request, response);
            } else if (pathInfo.equals("/admins")) {
                request.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(request, response);
            } else if (pathInfo.equals("/register")) {
                request.getRequestDispatcher("/WEB-INF/views/adminRegister.jsp").forward(request, response);
            } else if (pathInfo.startsWith("/edit")) {
                String username = request.getParameter("username");
                Admin admin = adminService.getAdminByUsername(username);
                if (admin != null) {
                    request.setAttribute("admin", admin);
                    request.getRequestDispatcher("/WEB-INF/views/editAdmin.jsp").forward(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Admin not found");
                }
            } else if (pathInfo.startsWith("/delete")) {
                String username = request.getParameter("username");
                Admin currentAdmin = (Admin) session.getAttribute("admin");
                if (username != null && !username.equals(currentAdmin.getUsername())) {
                    if (adminService.deleteAdmin(username)) {
                        response.sendRedirect(request.getContextPath() + "/admin/admins?success=Admin+deleted+successfully");
                    } else {
                        response.sendRedirect(request.getContextPath() + "/admin/admins?error=Failed+to+delete+admin");
                    }
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/admins?error=Cannot+delete+own+account");
                }
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid admin path");
            }
        } catch (Exception e) {
            System.err.println("Error in AdminServlet doGet: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An unexpected error occurred");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userType"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();

        try {
            if (pathInfo != null && pathInfo.equals("/add-table")) {
                response.sendRedirect(request.getContextPath() + "/admin");
            } else if (pathInfo != null && pathInfo.equals("/register")) {
                handleAdminRegistration(request, response);
            } else if (pathInfo != null && pathInfo.equals("/edit")) {
                handleAdminUpdate(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid admin POST path");
            }
        } catch (Exception e) {
            System.err.println("Error in AdminServlet doPost: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An unexpected error occurred");
        }
    }

    private void handleAdminRegistration(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String role = request.getParameter("role");

        if (username == null || password == null || confirmPassword == null || fullName == null || role == null ||
                username.trim().isEmpty() || password.trim().isEmpty() || confirmPassword.trim().isEmpty() ||
                fullName.trim().isEmpty() || role.trim().isEmpty()) {
            request.setAttribute("error", "All required fields must be filled");
            request.getRequestDispatcher("/WEB-INF/views/adminRegister.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match");
            request.getRequestDispatcher("/WEB-INF/views/adminRegister.jsp").forward(request, response);
            return;
        }

        if (adminService.getAdminByUsername(username) != null || userService.getUserByUsername(username) != null) {
            request.setAttribute("error", "Username already exists");
            request.getRequestDispatcher("/WEB-INF/views/adminRegister.jsp").forward(request, response);
            return;
        }

        Admin newAdmin = new Admin(username, password, fullName, email, role);
        if (adminService.addAdmin(newAdmin)) {
            response.sendRedirect(request.getContextPath() + "/admin/admins?success=Admin+registered+successfully");
        } else {
            request.setAttribute("error", "Failed to register admin");
            request.getRequestDispatcher("/WEB-INF/views/adminRegister.jsp").forward(request, response);
        }
    }

    private void handleAdminUpdate(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String role = request.getParameter("role");

        if (password == null || fullName == null || role == null ||
                password.trim().isEmpty() || fullName.trim().isEmpty() || role.trim().isEmpty()) {
            request.setAttribute("error", "All required fields must be filled");
            Admin admin = adminService.getAdminByUsername(username);
            request.setAttribute("admin", admin);
            request.getRequestDispatcher("/WEB-INF/views/editAdmin.jsp").forward(request, response);
            return;
        }

        Admin updatedAdmin = new Admin(username, password, fullName, email, role);
        if (adminService.updateAdmin(updatedAdmin)) {
            HttpSession session = request.getSession(false);
            if (session != null && username.equals(((Admin) session.getAttribute("admin")).getUsername())) {
                session.setAttribute("admin", updatedAdmin);
            }
            response.sendRedirect(request.getContextPath() + "/admin/admins?success=Admin+updated+successfully");
        } else {
            request.setAttribute("error", "Failed to update admin");
            Admin admin = adminService.getAdminByUsername(username);
            request.setAttribute("admin", admin);
            request.getRequestDispatcher("/WEB-INF/views/editAdmin.jsp").forward(request, response);
        }
    }
}