<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tableanddine.model.Reservation, com.tableanddine.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.hasAdminAccess()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reservation Management – Admin Portal</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; flex-wrap: wrap; gap: 1rem;">
        <div>
            <div class="section-tag">Booking Admin</div>
            <h1 class="section-title">All Dining Table Reservations</h1>
        </div>
        <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-outline-sm">&larr; Back to Dashboard</a>
    </div>

    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success">
            ✅ <%= session.getAttribute("successMessage") %>
        </div>
        <% session.removeAttribute("successMessage"); %>
    <% } %>

    <div class="table-responsive">
        <table class="data-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Customer Name</th>
                    <th>Phone</th>
                    <th>Table</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Guests</th>
                    <th>Special Requests</th>
                    <th>Status</th>
                    <th>Change Status</th>
                </tr>
            </thead>
            <tbody>
                <% if (reservations != null && !reservations.isEmpty()) {
                    for (Reservation r : reservations) { %>
                        <tr>
                            <td>#<%= r.getReservationId() %></td>
                            <td><strong><%= r.getCustomerName() %></strong></td>
                            <td><%= r.getCustomerPhone() %></td>
                            <td><strong><%= r.getTableNumber() %></strong></td>
                            <td><%= r.getReservationDate() %></td>
                            <td><%= r.getReservationTime() %></td>
                            <td><%= r.getGuests() %> People</td>
                            <td><small><%= r.getSpecialRequests() != null ? r.getSpecialRequests() : "-" %></small></td>
                            <td>
                                <span class="table-status-pill status-<%= r.getStatus().toLowerCase() %>">
                                    <%= r.getStatus() %>
                                </span>
                            </td>
                            <td>
                                <form action="<%= request.getContextPath() %>/admin/reservations" method="post" style="display: flex; gap: 0.35rem; align-items: center;">
                                    <input type="hidden" name="reservationId" value="<%= r.getReservationId() %>">
                                    <select name="status" class="form-control" style="padding: 0.25rem 0.5rem; font-size: 0.8rem; width: auto;">
                                        <option value="CONFIRMED" <%= "CONFIRMED".equalsIgnoreCase(r.getStatus()) ? "selected" : "" %>>CONFIRMED</option>
                                        <option value="PENDING" <%= "PENDING".equalsIgnoreCase(r.getStatus()) ? "selected" : "" %>>PENDING</option>
                                        <option value="CANCELLED" <%= "CANCELLED".equalsIgnoreCase(r.getStatus()) ? "selected" : "" %>>CANCELLED</option>
                                    </select>
                                    <button type="submit" class="btn btn-outline-sm" style="padding: 0.25rem 0.6rem;">Set</button>
                                </form>
                            </td>
                        </tr>
                <%  }
                } else { %>
                    <tr>
                        <td colspan="10" style="text-align: center; padding: 2rem;">No reservations registered yet.</td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="/common/footer.jsp" />
</body>
</html>
