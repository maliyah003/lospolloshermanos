package com.restaurant.servlet;

import com.restaurant.model.MenuItem;
import com.restaurant.service.MenuService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/menu", "/menu/*"})
public class MenuServlet extends HttpServlet {
    private MenuService menuService;

    @Override
    public void init() throws ServletException {
        super.init();
        menuService = (MenuService) getServletContext().getAttribute("menuService");
        if (menuService == null) {
            menuService = MenuService.getInstance(getServletContext());
            getServletContext().setAttribute("menuService", menuService);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        HttpSession session = request.getSession(false);

        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                List<MenuItem> items = menuService.getAllMenuItems();
                System.out.println("MenuServlet: Retrieved " + items.size() + " menu items for display");
                request.setAttribute("menuItems", items);
                request.getRequestDispatcher("/menu.jsp").forward(request, response);
            } else if (pathInfo.equals("/edit")) {
                if (session == null || session.getAttribute("admin") == null) {
                    response.sendRedirect(request.getContextPath() + "/login?redirect=menu");
                    return;
                }
                String itemId = request.getParameter("itemId");
                if (itemId == null || itemId.trim().isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing item ID");
                    return;
                }
                MenuItem menuItem = menuService.getMenuItemById(itemId);
                if (menuItem == null) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Menu item not found");
                    return;
                }
                request.setAttribute("menuItem", menuItem);
                request.getRequestDispatcher("/WEB-INF/views/editMenuItem.jsp").forward(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid menu path");
            }
        } catch (Exception e) {
            System.err.println("MenuServlet: Error in doGet: " + e.getMessage());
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
                response.sendRedirect(request.getContextPath() + "/menu");
            } else if (pathInfo.equals("/add")) {
                handleAddMenuItem(request, response);
            } else if (pathInfo.equals("/edit")) {
                handleEditMenuItem(request, response);
            } else if (pathInfo.equals("/delete")) {
                handleDeleteMenuItem(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Invalid menu path");
            }
        } catch (Exception e) {
            System.err.println("MenuServlet: Error in doPost: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An unexpected error occurred");
        }
    }

    private void handleAddMenuItem(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=menu");
            return;
        }

        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");
        String category = request.getParameter("category");
        String description = request.getParameter("description");

        if (name == null || priceStr == null || category == null || description == null ||
                name.trim().isEmpty() || priceStr.trim().isEmpty() || category.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin?error=All+fields+are+required");
            return;
        }

        try {
            double price = Double.parseDouble(priceStr);
            if (price < 0) {
                response.sendRedirect(request.getContextPath() + "/admin?error=Price+must+be+a+positive+number");
                return;
            }

            MenuItem menuItem = new MenuItem(name, price, category, description);
            menuService.addMenuItem(menuItem);
            System.out.println("MenuServlet: Added menu item " + name);
            response.sendRedirect(request.getContextPath() + "/admin?success=Menu+item+added+successfully");
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin?error=Invalid+price+format");
        }
    }

    private void handleEditMenuItem(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=menu/edit?itemId=" + request.getParameter("itemId"));
            return;
        }

        String itemId = request.getParameter("itemId");
        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");
        String category = request.getParameter("category");
        String description = request.getParameter("description");

        if (itemId == null || name == null || priceStr == null || category == null || description == null ||
                itemId.trim().isEmpty() || name.trim().isEmpty() || priceStr.trim().isEmpty() || category.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/menu/edit?itemId=" + itemId + "&error=All+fields+are+required");
            return;
        }

        try {
            double price = Double.parseDouble(priceStr);
            if (price < 0) {
                response.sendRedirect(request.getContextPath() + "/menu/edit?itemId=" + itemId + "&error=Price+must+be+a+positive+number");
                return;
            }

            MenuItem updatedItem = new MenuItem(name, price, category, description);
            updatedItem.setItemId(itemId);

            if (menuService.updateMenuItem(itemId, updatedItem)) {
                System.out.println("MenuServlet: Updated menu item ID " + itemId);
                response.sendRedirect(request.getContextPath() + "/admin?success=Menu+item+updated+successfully");
            } else {
                response.sendRedirect(request.getContextPath() + "/menu/edit?itemId=" + itemId + "&error=Failed+to+update+menu+item");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/menu/edit?itemId=" + itemId + "&error=Invalid+price+format");
        }
    }

    private void handleDeleteMenuItem(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=menu");
            return;
        }

        String itemId = request.getParameter("itemId");
        if (itemId == null || itemId.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin?error=Missing+item+ID");
            return;
        }

        if (menuService.deleteMenuItem(itemId)) {
            System.out.println("MenuServlet: Deleted menu item ID " + itemId);
            response.sendRedirect(request.getContextPath() + "/admin?success=Menu+item+deleted+successfully");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin?error=Failed+to+delete+menu+item");
        }
    }
}