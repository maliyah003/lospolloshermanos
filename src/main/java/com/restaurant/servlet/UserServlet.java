package com.restaurant.servlet;

import com.restaurant.model.User;
import com.restaurant.model.Admin;
import com.restaurant.model.Reservation;
import com.restaurant.service.UserService;
import com.restaurant.service.AdminService;
import com.restaurant.service.ReservationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/login", "/logout", "/register", "/profile", "/profile/*", "/auth/check"})
public class UserServlet extends HttpServlet {
    private final UserService userService = UserService.getInstance();
    private final AdminService adminService = AdminService.getInstance();
    private final ReservationService reservationService = ReservationService.getInstance();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        try {
            switch (path) {
                case "/login":
                    HttpSession session = request.getSession(false);
                    if (session != null && (session.getAttribute("user") != null || session.getAttribute("admin") != null)) {
                        String redirect = request.getParameter("redirect");
                        if (redirect != null && redirect.equals("feedback")) {
                            response.sendRedirect(request.getContextPath() + "/feedback/add");
                        } else {
                            response.sendRedirect(request.getContextPath() + "/home");
                        }
                        return;
                    }
                    request.getRequestDispatcher("/WEB-INF/views/customerLogin.jsp").forward(request, response);
                    break;
                case "/logout":
                    session = request.getSession(false);
                    if (session != null) {
                        session.invalidate();
                    }
                    response.sendRedirect(request.getContextPath() + "/home");
                    break;
                case "/register":
                    request.getRequestDispatcher("/WEB-INF/views/signup.jsp").forward(request, response);
                    break;
                case "/profile":
                    session = request.getSession(false);
                    if (session == null || (session.getAttribute("user") == null && session.getAttribute("admin") == null)) {
                        response.sendRedirect(request.getContextPath() + "/login");
                        return;
                    }
                    String pathInfo = request.getPathInfo();
                    if (pathInfo == null || pathInfo.equals("/")) {
                        User user = (User) session.getAttribute("user");
                        if (user == null) {
                            response.sendRedirect(request.getContextPath() + "/login");
                            return;
                        }
                        request.setAttribute("user", user);
                        Reservation[] allReservations = reservationService.getAllReservations();
                        List<Reservation> userReservations = new ArrayList<>();
                        List<Integer> reservationIndexes = new ArrayList<>(); // Positions in the full list
                        if (allReservations != null) {
                            for (int i = 0; i < allReservations.length; i++) {
                                Reservation reservation = allReservations[i];
                                if (reservation != null && user.getUsername().equals(reservation.getUsername())) {
                                    userReservations.add(reservation);
                                    reservationIndexes.add(i);
                                }
                            }
                        }
                        request.setAttribute("userReservations", userReservations);
                        request.setAttribute("reservationIndexes", reservationIndexes);
                        request.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(request, response);
                    } else if (pathInfo.equals("/edit")) {
                        request.getRequestDispatcher("/WEB-INF/views/editProfile.jsp").forward(request, response);
                    } else {
                        response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid profile path");
                    }
                    break;
                case "/auth/check":
                    response.setContentType("application/json");
                    session = request.getSession(false);
                    boolean isAuthenticated = session != null && (session.getAttribute("user") != null || session.getAttribute("admin") != null);
                    System.out.println("UserServlet: Checking authentication, isAuthenticated=" + isAuthenticated);
                    response.getWriter().write("{\"isAuthenticated\":" + isAuthenticated + "}");
                    break;
                default:
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid path");
                    break;
            }
        } catch (Exception e) {
            System.err.println("Error in UserServlet doGet: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An unexpected error occurred");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        String pathInfo = request.getPathInfo();

        try {
            if ("/login".equals(path)) {
                handleLogin(request, response);
            } else if ("/register".equals(path)) {
                handleRegistration(request, response);
            } else if ("/profile".equals(path)) {
                if (pathInfo != null && pathInfo.equals("/edit")) {
                    handleProfileUpdate(request, response);
                } else if (pathInfo != null && pathInfo.equals("/delete")) {
                    handleProfileDelete(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid profile path");
                }
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid path");
            }
        } catch (Exception e) {
            System.err.println("Error in UserServlet doPost: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An unexpected error occurred");
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("/WEB-INF/views/customerLogin.jsp").forward(request, response);
            return;
        }

        // Try authenticating as a customer first
        if (userService.authenticateUser(username, password)) {
            HttpSession session = request.getSession(true);
            User user = userService.getUserByUsername(username);
            session.setAttribute("user", user);
            session.setAttribute("userType", "customer");
            String redirect = request.getParameter("redirect");
            if (redirect != null && redirect.equals("feedback")) {
                response.sendRedirect(request.getContextPath() + "/feedback/add");
            } else {
                response.sendRedirect(request.getContextPath() + "/home");
            }
            return;
        }

        // Try authenticating as an admin
        if (adminService.authenticateAdmin(username, password)) {
            HttpSession session = request.getSession(true);
            Admin admin = adminService.getAdminByUsername(username);
            session.setAttribute("admin", admin);
            session.setAttribute("userType", "admin");
            response.sendRedirect(request.getContextPath() + "/admin");
            return;
        }

        // If both authentications fail
        request.setAttribute("error", "Invalid username or password");
        request.getRequestDispatcher("/WEB-INF/views/customerLogin.jsp").forward(request, response);
    }

    private void handleRegistration(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        if (username == null || password == null || confirmPassword == null || fullName == null ||
                username.trim().isEmpty() || password.trim().isEmpty() || confirmPassword.trim().isEmpty() || fullName.trim().isEmpty()) {
            request.setAttribute("error", "All required fields must be filled");
            request.getRequestDispatcher("/WEB-INF/views/signup.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match");
            request.getRequestDispatcher("/WEB-INF/views/signup.jsp").forward(request, response);
            return;
        }

        if (userService.getUserByUsername(username) != null || adminService.getAdminByUsername(username) != null) {
            request.setAttribute("error", "Username already exists");
            request.getRequestDispatcher("/WEB-INF/views/signup.jsp").forward(request, response);
            return;
        }

        User newUser = new User(username, password, fullName, email, phone);
        if (userService.addUser(newUser)) {
            HttpSession session = request.getSession(true);
            session.setAttribute("user", newUser);
            session.setAttribute("userType", "customer");
            response.sendRedirect(request.getContextPath() + "/home");
        } else {
            request.setAttribute("error", "Failed to register user");
            request.getRequestDispatcher("/WEB-INF/views/signup.jsp").forward(request, response);
        }
    }

    private void handleProfileUpdate(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        String username = currentUser.getUsername();
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        if (password == null || fullName == null || password.trim().isEmpty() || fullName.trim().isEmpty()) {
            request.setAttribute("error", "All required fields must be filled");
            request.getRequestDispatcher("/WEB-INF/views/editProfile.jsp").forward(request, response);
            return;
        }

        User updatedUser = new User(username, password, fullName, email, phone);
        if (userService.updateUser(updatedUser)) {
            session.setAttribute("user", updatedUser);
            request.setAttribute("success", "Profile updated successfully");
            response.sendRedirect(request.getContextPath() + "/profile");
        } else {
            request.setAttribute("error", "Failed to update profile");
            request.getRequestDispatcher("/WEB-INF/views/editProfile.jsp").forward(request, response);
        }
    }

    private void handleProfileDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        String username = currentUser.getUsername();

        if (userService.deleteUser(username)) {
            session.invalidate();
            response.sendRedirect(request.getContextPath() + "/home");
        } else {
            request.setAttribute("error", "Failed to delete account");
            request.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(request, response);
        }
    }
}