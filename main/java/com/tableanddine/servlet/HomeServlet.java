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

@WebServlet(name = "HomeServlet", urlPatterns = {"", "/home"})
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuItemDAO menuItemDAO = new MenuItemDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Load featured popular menu items for homepage
        List<MenuItem> popularItems = menuItemDAO.getAvailableMenuItems();
        if (popularItems.size() > 6) {
            popularItems = popularItems.subList(0, 6);
        }
        request.setAttribute("popularItems", popularItems);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
