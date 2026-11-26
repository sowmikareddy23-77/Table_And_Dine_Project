package com.tableanddine.servlet;

import com.tableanddine.dao.TableDAO;
import com.tableanddine.model.RestaurantTable;
import com.tableanddine.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminTableServlet", urlPatterns = {"/admin/tables"})
public class AdminTableServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TableDAO tableDAO = new TableDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !user.hasAdminAccess()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<RestaurantTable> tables = tableDAO.getAllTables();
        request.setAttribute("tables", tables);
        request.getRequestDispatcher("/admin/table-management.jsp").forward(request, response);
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
                String tableNumber = request.getParameter("tableNumber");
                int capacity = Integer.parseInt(request.getParameter("capacity"));
                String status = request.getParameter("status");

                RestaurantTable table = new RestaurantTable(0, tableNumber, capacity, status);
                boolean ok = tableDAO.addTable(table);
                if (ok) session.setAttribute("successMessage", "Table " + tableNumber + " added successfully!");

            } else if ("update".equalsIgnoreCase(action)) {
                int tableId = Integer.parseInt(request.getParameter("tableId"));
                String tableNumber = request.getParameter("tableNumber");
                int capacity = Integer.parseInt(request.getParameter("capacity"));
                String status = request.getParameter("status");

                RestaurantTable table = new RestaurantTable(tableId, tableNumber, capacity, status);
                boolean ok = tableDAO.updateTable(table);
                if (ok) session.setAttribute("successMessage", "Table " + tableNumber + " updated!");

            } else if ("delete".equalsIgnoreCase(action)) {
                int tableId = Integer.parseInt(request.getParameter("tableId"));
                boolean ok = tableDAO.deleteTable(tableId);
                if (ok) session.setAttribute("successMessage", "Table deleted successfully.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error managing table: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/admin/tables");
    }
}
