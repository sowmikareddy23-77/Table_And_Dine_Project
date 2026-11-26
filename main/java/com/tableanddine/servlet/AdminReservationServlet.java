package com.tableanddine.servlet;

import com.tableanddine.dao.ReservationDAO;
import com.tableanddine.model.Reservation;
import com.tableanddine.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminReservationServlet", urlPatterns = {"/admin/reservations"})
public class AdminReservationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ReservationDAO reservationDAO = new ReservationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !user.hasAdminAccess()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<Reservation> reservations = reservationDAO.getAllReservations();
        request.setAttribute("reservations", reservations);
        request.getRequestDispatcher("/admin/reservation-management.jsp").forward(request, response);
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

        String reservationIdStr = request.getParameter("reservationId");
        String status = request.getParameter("status");

        if (reservationIdStr != null && status != null) {
            try {
                int resId = Integer.parseInt(reservationIdStr);
                boolean ok = reservationDAO.updateReservationStatus(resId, status);
                if (ok) {
                    session.setAttribute("successMessage", "Reservation #" + resId + " updated to " + status + ".");
                } else {
                    session.setAttribute("errorMessage", "Failed to update reservation status.");
                }
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Error: " + e.getMessage());
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/reservations");
    }
}
