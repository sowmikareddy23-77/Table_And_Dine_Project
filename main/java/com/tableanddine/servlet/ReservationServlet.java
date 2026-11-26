package com.tableanddine.servlet;

import com.tableanddine.dao.ReservationDAO;
import com.tableanddine.dao.TableDAO;
import com.tableanddine.model.Reservation;
import com.tableanddine.model.RestaurantTable;
import com.tableanddine.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.util.List;

@WebServlet(name = "ReservationServlet", urlPatterns = {"/reservation"})
public class ReservationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TableDAO tableDAO = new TableDAO();
    private ReservationDAO reservationDAO = new ReservationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // Load tables for interactive selector
        List<RestaurantTable> allTables = tableDAO.getAllTables();
        request.setAttribute("tables", allTables);

        // If user logged in, load their past bookings
        if (user != null) {
            List<Reservation> userReservations = reservationDAO.getReservationsByUserId(user.getUserId());
            request.setAttribute("userReservations", userReservations);
        }

        request.getRequestDispatcher("/reservation.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            session.setAttribute("errorMessage", "Please log in or register before making a reservation.");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String dateStr = request.getParameter("reservationDate");
        String timeStr = request.getParameter("reservationTime");
        String guestsStr = request.getParameter("guests");
        String tableIdStr = request.getParameter("tableId");
        String specialRequests = request.getParameter("specialRequests");

        try {
            Date date = Date.valueOf(dateStr);
            // Append seconds if user supplied HH:MM
            if (timeStr.length() == 5) {
                timeStr += ":00";
            }
            Time time = Time.valueOf(timeStr);
            int guests = Integer.parseInt(guestsStr);
            int tableId = Integer.parseInt(tableIdStr);

            RestaurantTable table = tableDAO.getTableById(tableId);
            if (table == null) {
                request.setAttribute("errorMessage", "Selected table does not exist!");
                doGet(request, response);
                return;
            }

            // Validation 1: Capacity Check
            if (guests > table.getCapacity()) {
                request.setAttribute("errorMessage", "Table " + table.getTableNumber() + " only accommodates up to " 
                        + table.getCapacity() + " guests. Please choose a larger table or decrease guest count.");
                doGet(request, response);
                return;
            }

            // Validation 2: Double Booking Prevention
            if (reservationDAO.isTableDoubleBooked(tableId, date, time)) {
                request.setAttribute("errorMessage", "Table " + table.getTableNumber() + " is already reserved on " 
                        + dateStr + " around " + timeStr + ". Please pick another time slot or table!");
                doGet(request, response);
                return;
            }

            // Create Reservation
            Reservation res = new Reservation();
            res.setUserId(user.getUserId());
            res.setTableId(tableId);
            res.setReservationDate(date);
            res.setReservationTime(time);
            res.setGuests(guests);
            res.setSpecialRequests(specialRequests);

            boolean success = reservationDAO.createReservation(res);
            if (success) {
                session.setAttribute("successMessage", "Table " + table.getTableNumber() + " reserved successfully for " + guests + " guests on " + dateStr + " at " + timeStr + "!");
                response.sendRedirect(request.getContextPath() + "/reservation");
            } else {
                request.setAttribute("errorMessage", "Database error while booking table. Please try again.");
                doGet(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Invalid date, time or guest input: " + e.getMessage());
            doGet(request, response);
        }
    }
}
