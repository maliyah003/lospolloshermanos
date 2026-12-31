package com.restaurant.servlet;

import com.restaurant.model.User;
import com.restaurant.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(urlPatterns = {"/users/edit", "/users/delete"})
public class UserAdminServlet extends HttpServlet {
    private final UserService userService = UserService.getInstance();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userType"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String path = request.getServletPath();
        if ("/users/edit".equals(path)) {
            String username = request.getParameter("username");
            User user = userService.getUserByUsername(username);
            if (user != null) {
                request.setAttribute("user", user);
                request.getRequestDispatcher("/WEB-INF/views/adminEditUser.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/admin?error=User+not+found");
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid path");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userType"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String path = request.getServletPath();
        if ("/users/edit".equals(path)) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");

            if (password == null || fullName == null || password.trim().isEmpty() || fullName.trim().isEmpty()) {
                request.setAttribute("error", "All required fields must be filled");
                User user = userService.getUserByUsername(username);
                request.setAttribute("user", user);
                request.getRequestDispatcher("/WEB-INF/views/adminEditUser.jsp").forward(request, response);
                return;
            }

            User updatedUser = new User(username, password, fullName, email, phone);
            if (userService.updateUser(updatedUser)) {
                response.sendRedirect(request.getContextPath() + "/admin?success=User+updated+successfully");
            } else {
                request.setAttribute("error", "Failed to update user");
                request.setAttribute("user", updatedUser);
                request.getRequestDispatcher("/WEB-INF/views/adminEditUser.jsp").forward(request, response);
            }
        } else if ("/users/delete".equals(path)) {
            String username = request.getParameter("username");
            if (username != null && username.equals("admin")) {
                response.sendRedirect(request.getContextPath() + "/admin?error=Cannot+delete+admin+account");
                return;
            }
            if (userService.deleteUser(username)) {
                response.sendRedirect(request.getContextPath() + "/admin?success=User+deleted+successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin?error=Failed+to+delete+user");
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid path");
        }
    }
}