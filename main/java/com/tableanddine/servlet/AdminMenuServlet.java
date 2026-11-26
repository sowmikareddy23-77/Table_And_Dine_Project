package com.tableanddine.servlet;

import com.tableanddine.dao.MenuItemDAO;
import com.tableanddine.model.MenuItem;
import com.tableanddine.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet(name = "AdminMenuServlet", urlPatterns = {"/admin/menu"})
public class AdminMenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuItemDAO menuItemDAO = new MenuItemDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !user.hasAdminAccess()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<MenuItem> items = menuItemDAO.getAllMenuItems();
        request.setAttribute("menuItems", items);
        request.getRequestDispatcher("/admin/menu-management.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !user.hasAdminAccess()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("add".equalsIgnoreCase(action)) {
                String name = request.getParameter("itemName");
                String description = request.getParameter("description");
                String category = request.getParameter("category");
                BigDecimal price = new BigDecimal(request.getParameter("price"));
                String image = request.getParameter("image");
                boolean available = "true".equalsIgnoreCase(request.getParameter("availability"));

                MenuItem item = new MenuItem(0, name, description, category, price, image, available);
                boolean ok = menuItemDAO.addMenuItem(item);
                if (ok) session.setAttribute("successMessage", "Menu item added successfully!");

            } else if ("update".equalsIgnoreCase(action)) {
                int itemId = Integer.parseInt(request.getParameter("itemId"));
                String name = request.getParameter("itemName");
                String description = request.getParameter("description");
                String category = request.getParameter("category");
                BigDecimal price = new BigDecimal(request.getParameter("price"));
                String image = request.getParameter("image");
                boolean available = "true".equalsIgnoreCase(request.getParameter("availability"));

                MenuItem item = new MenuItem(itemId, name, description, category, price, image, available);
                boolean ok = menuItemDAO.updateMenuItem(item);
                if (ok) session.setAttribute("successMessage", "Menu item #" + itemId + " updated successfully!");

            } else if ("delete".equalsIgnoreCase(action)) {
                int itemId = Integer.parseInt(request.getParameter("itemId"));
                boolean ok = menuItemDAO.deleteMenuItem(itemId);
                if (ok) session.setAttribute("successMessage", "Menu item deleted successfully.");

            } else if ("toggle".equalsIgnoreCase(action)) {
                int itemId = Integer.parseInt(request.getParameter("itemId"));
                boolean avail = Boolean.parseBoolean(request.getParameter("status"));
                menuItemDAO.toggleAvailability(itemId, avail);
                session.setAttribute("successMessage", "Availability toggled.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error processing menu action: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/admin/menu");
    }
}
