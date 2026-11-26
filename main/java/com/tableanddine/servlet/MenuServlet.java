package com.tableanddine.servlet;

import com.tableanddine.dao.MenuItemDAO;
import com.tableanddine.model.MenuItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "MenuServlet", urlPatterns = {"/menu"})
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuItemDAO menuItemDAO = new MenuItemDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String category = request.getParameter("category");
        List<MenuItem> items;

        if (category != null && !category.trim().isEmpty() && !"All".equalsIgnoreCase(category)) {
            items = menuItemDAO.getMenuItemsByCategory(category);
            request.setAttribute("selectedCategory", category);
        } else {
            items = menuItemDAO.getAvailableMenuItems();
            request.setAttribute("selectedCategory", "All");
        }

        request.setAttribute("menuItems", items);
        request.getRequestDispatcher("/menu.jsp").forward(request, response);
    }
}
