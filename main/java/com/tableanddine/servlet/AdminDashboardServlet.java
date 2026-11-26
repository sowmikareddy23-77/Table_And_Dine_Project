package com.tableanddine.servlet;

import com.tableanddine.dao.MenuItemDAO;
import com.tableanddine.dao.OrderDAO;
import com.tableanddine.dao.ReservationDAO;
import com.tableanddine.dao.TableDAO;
import com.tableanddine.dao.UserDAO;
import com.tableanddine.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "AdminDashboardServlet", urlPatterns = {"/admin/dashboard", "/admin"})
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();
    private MenuItemDAO menuItemDAO = new MenuItemDAO();
    private OrderDAO orderDAO = new OrderDAO();
    private ReservationDAO reservationDAO = new ReservationDAO();
    private TableDAO tableDAO = new TableDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // Admin Security Check
        if (user == null || !user.hasAdminAccess()) {
            response.sendRedirect(request.getContextPath() + "/login?adminRequired=true");
            return;
        }

        // Fetch Dashboard KPI Statistics
        int totalCustomers = userDAO.getTotalCustomerCount();
        int totalMenuItems = menuItemDAO.getTotalMenuItemsCount();
        int totalOrders = orderDAO.getTotalOrderCount();
        int totalReservations = reservationDAO.getTotalReservationCount();
        int totalTables = tableDAO.getTotalTableCount();

        request.setAttribute("totalCustomers", totalCustomers);
        request.setAttribute("totalMenuItems", totalMenuItems);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("totalReservations", totalReservations);
        request.setAttribute("totalTables", totalTables);

        // Recent orders and reservations for overview
        request.setAttribute("recentOrders", orderDAO.getAllOrders());
        request.setAttribute("recentReservations", reservationDAO.getAllReservations());

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}
