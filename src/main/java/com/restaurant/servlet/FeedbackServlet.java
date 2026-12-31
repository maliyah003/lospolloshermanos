package com.restaurant.servlet;

import com.restaurant.model.Feedback;
import com.restaurant.model.User;
import com.restaurant.service.FeedbackService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

@WebServlet(urlPatterns = {"/feedback", "/feedback/*"})
public class FeedbackServlet extends HttpServlet {
    private final FeedbackService feedbackService = FeedbackService.getInstance();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        HttpSession session = request.getSession(false);

        try {
            if (pathInfo != null && pathInfo.equals("/add")) {
                System.out.println("FeedbackServlet: Handling GET /feedback/add");
                if (session == null || session.getAttribute("user") == null) {
                    System.out.println("FeedbackServlet: User not logged in, redirecting to login");
                    response.sendRedirect(request.getContextPath() + "/login?redirect=feedback");
                    return;
                }
                request.getRequestDispatcher("/WEB-INF/views/addFeedback.jsp").forward(request, response);
            } else if (pathInfo != null && pathInfo.equals("/edit")) {
                System.out.println("FeedbackServlet: Handling GET /feedback/edit");
                if (session == null || session.getAttribute("user") == null) {
                    System.out.println("FeedbackServlet: User not logged in, redirecting to login");
                    response.sendRedirect(request.getContextPath() + "/login?redirect=feedback");
                    return;
                }
                String feedbackId = request.getParameter("feedbackId");
                if (feedbackId == null || feedbackId.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing feedback ID");
                    return;
                }
                Feedback feedback = feedbackService.getFeedbackById(feedbackId);
                if (feedback == null) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Feedback not found");
                    return;
                }
                request.setAttribute("feedback", feedback);
                request.getRequestDispatcher("/WEB-INF/views/editFeedback.jsp").forward(request, response);
            } else {
                System.err.println("FeedbackServlet: Invalid GET path: " + pathInfo);
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid feedback path");
            }
        } catch (Exception e) {
            System.err.println("FeedbackServlet: Error in doGet: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An unexpected error occurred");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        HttpSession session = request.getSession(false);

        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                handleAddFeedback(request, response);
            } else if (pathInfo.equals("/edit")) {
                handleEditFeedback(request, response);
            } else if (pathInfo.equals("/delete")) {
                handleDeleteFeedback(request, response);
            } else if (pathInfo.equals("/add")) {
                handleAddFeedbackFromPage(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid feedback path");
            }
        } catch (Exception e) {
            System.err.println("FeedbackServlet: Error in doPost: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An unexpected error occurred");
        }
    }

    private void handleAddFeedback(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=feedback");
            return;
        }

        User user = (User) session.getAttribute("user");
        String username = user.getUsername();
        String comment = request.getParameter("comment");
        String ratingStr = request.getParameter("rating");

        if (comment == null || ratingStr == null || comment.trim().isEmpty() || ratingStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "All fields are required");
            return;
        }

        try {
            int rating = Integer.parseInt(ratingStr);
            if (rating < 1 || rating > 5) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Rating must be between 1 and 5");
                return;
            }

            Feedback feedback = new Feedback(username, comment, rating);
            feedbackService.addFeedback(feedback);
            System.out.println("FeedbackServlet: Added feedback for user " + username);
            response.sendRedirect(request.getContextPath() + "/profile");
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid rating format");
        }
    }

    private void handleAddFeedbackFromPage(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=feedback");
            return;
        }

        User user = (User) session.getAttribute("user");
        String username = user.getUsername();
        String comment = request.getParameter("comment");
        String ratingStr = request.getParameter("rating");

        if (comment == null || ratingStr == null || comment.trim().isEmpty() || ratingStr.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("/WEB-INF/views/addFeedback.jsp").forward(request, response);
            return;
        }

        try {
            int rating = Integer.parseInt(ratingStr);
            if (rating < 1 || rating > 5) {
                request.setAttribute("error", "Rating must be between 1 and 5");
                request.getRequestDispatcher("/WEB-INF/views/addFeedback.jsp").forward(request, response);
                return;
            }

            Feedback feedback = new Feedback(username, comment, rating);
            feedbackService.addFeedback(feedback);
            System.out.println("FeedbackServlet: Added feedback from page for user " + username);
            response.sendRedirect(request.getContextPath() + "/profile");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid rating format");
            request.getRequestDispatcher("/WEB-INF/views/addFeedback.jsp").forward(request, response);
        }
    }

    private void handleEditFeedback(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=feedback");
            return;
        }

        User user = (User) session.getAttribute("user");
        String username = user.getUsername();
        String feedbackId = request.getParameter("feedbackId");
        String comment = request.getParameter("comment");
        String ratingStr = request.getParameter("rating");

        if (feedbackId == null || comment == null || ratingStr == null || comment.trim().isEmpty() || ratingStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "All fields are required");
            return;
        }

        try {
            int rating = Integer.parseInt(ratingStr);
            if (rating < 1 || rating > 5) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Rating must be between 1 and 5");
                return;
            }

            Feedback updatedFeedback = new Feedback(username, comment, rating);
            updatedFeedback.setFeedbackId(feedbackId);
            updatedFeedback.setDate(LocalDate.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd")));

            if (feedbackService.updateFeedback(feedbackId, updatedFeedback)) {
                System.out.println("FeedbackServlet: Updated feedback ID " + feedbackId + " for user " + username);
                response.sendRedirect(request.getContextPath() + "/profile");
            } else {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Failed to update feedback");
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid rating format");
        }
    }

    private void handleDeleteFeedback(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || (session.getAttribute("user") == null && session.getAttribute("admin") == null)) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=feedback");
            return;
        }

        String feedbackId = request.getParameter("feedbackId");
        if (feedbackId == null || feedbackId.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing feedback ID");
            return;
        }

        if (feedbackService.deleteFeedback(feedbackId)) {
            String redirectPath = session.getAttribute("user") != null ? "/profile" : "/admin.jsp";
            System.out.println("FeedbackServlet: Deleted feedback ID " + feedbackId + ", redirecting to " + redirectPath);
            response.sendRedirect(request.getContextPath() + redirectPath);
        } else {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Failed to delete feedback");
        }
    }
}