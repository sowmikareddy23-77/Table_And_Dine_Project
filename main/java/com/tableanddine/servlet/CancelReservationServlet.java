package com.tableanddine.servlet;

import com.tableanddine.dao.ReservationDAO;
import com.tableanddine.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "CancelReservationServlet", urlPatterns = {"/cancel-reservation"})
public class CancelReservationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ReservationDAO reservationDAO = new ReservationDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String reservationIdStr = request.getParameter("reservationId");
        if (reservationIdStr != null) {
            try {
                int resId = Integer.parseInt(reservationIdStr);
                boolean ok = reservationDAO.cancelReservation(resId, user.getUserId());
                if (ok) {
                    session.setAttribute("successMessage", "Reservation #" + resId + " was successfully cancelled.");
                } else {
                    session.setAttribute("errorMessage", "Unable to cancel reservation.");
                }
            } catch (NumberFormatException ignored) {}
        }
        response.sendRedirect(request.getContextPath() + "/reservation");
    }
}
