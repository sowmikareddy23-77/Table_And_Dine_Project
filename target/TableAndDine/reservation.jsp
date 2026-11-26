<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tableanddine.model.RestaurantTable, com.tableanddine.model.Reservation, com.tableanddine.model.User" %>
<%
    List<RestaurantTable> tables = (List<RestaurantTable>) request.getAttribute("tables");
    List<Reservation> userReservations = (List<Reservation>) request.getAttribute("userReservations");
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table Reservation – Table and Dine</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div class="section-header">
        <div class="section-tag">Instant Booking</div>
        <h1 class="section-title">Reserve Your Dining Table</h1>
        <p style="color: var(--text-secondary); margin-top: 0.5rem;">Select your preferred table, date, and dining time slot. Automated double-booking check protects your reservation.</p>
    </div>

    <% if (request.getAttribute("errorMessage") != null) { %>
        <div class="alert alert-error">
            ⚠️ <%= request.getAttribute("errorMessage") %>
        </div>
    <% } %>
    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success">
            ✅ <%= session.getAttribute("successMessage") %>
        </div>
        <% session.removeAttribute("successMessage"); %>
    <% } %>

    <div style="display: grid; grid-template-columns: 1.4fr 1.6fr; gap: 3rem; margin-top: 2rem; align-items: start;">
        <!-- Reservation Form -->
        <div class="form-card" style="margin: 0; max-width: 100%;">
            <h3 style="font-family: var(--font-heading); font-size: 1.4rem; margin-bottom: 1.5rem;">Reservation Details</h3>

            <form action="<%= request.getContextPath() %>/reservation" method="post">
                <input type="hidden" id="selectedTableId" name="tableId" value="1" required>

                <div class="form-group">
                    <label>Selected Table</label>
                    <div id="selectedTableDisplay" style="padding: 0.75rem 1rem; background: #FFF3EB; border: 1px solid #FCD9C4; border-radius: 8px; font-weight: 700; color: var(--primary-orange);">
                        T-01 (Window Cozy) (Max: 2 Guests)
                    </div>
                    <small style="color: var(--text-muted);">Click any table on the right side map to change selection.</small>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <div class="form-group">
                        <label for="reservationDate">Reservation Date</label>
                        <input type="date" id="reservationDate" name="reservationDate" class="form-control" required>
                    </div>

                    <div class="form-group">
                        <label for="reservationTime">Time Slot</label>
                        <select id="reservationTime" name="reservationTime" class="form-control" required>
                            <option value="12:00:00">12:00 PM (Lunch)</option>
                            <option value="13:00:00">01:00 PM (Lunch)</option>
                            <option value="14:00:00">02:00 PM (Lunch)</option>
                            <option value="19:00:00">07:00 PM (Dinner)</option>
                            <option value="19:30:00">07:30 PM (Dinner)</option>
                            <option value="20:00:00" selected>08:00 PM (Dinner)</option>
                            <option value="20:30:00">08:30 PM (Dinner)</option>
                            <option value="21:00:00">09:00 PM (Dinner)</option>
                            <option value="21:30:00">09:30 PM (Dinner)</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label for="guests">Number of Guests</label>
                    <input type="number" id="guests" name="guests" min="1" max="15" value="2" class="form-control" required>
                    <small style="color: var(--text-muted);">Ensure guest count does not exceed chosen table capacity.</small>
                </div>

                <div class="form-group">
                    <label for="specialRequests">Special Requests (Optional)</label>
                    <textarea id="specialRequests" name="specialRequests" class="form-control" rows="3" placeholder="Anniversary flower decoration, high-chair for toddler, quiet corner..."></textarea>
                </div>

                <% if (user == null) { %>
                    <div class="alert alert-error" style="margin: 1rem 0; font-size: 0.85rem;">
                        ⚠️ You must be signed in to confirm table reservation.
                    </div>
                    <a href="<%= request.getContextPath() %>/login" class="btn btn-primary" style="width: 100%; padding: 0.85rem;">
                        Sign In to Reserve
                    </a>
                <% } else { %>
                    <button type="submit" class="btn btn-primary" style="width: 100%; padding: 0.85rem; font-size: 1.05rem;">
                        Confirm Table Reservation
                    </button>
                <% } %>
            </form>
        </div>

        <!-- Interactive Table Picker -->
        <div>
            <h3 style="font-family: var(--font-heading); font-size: 1.4rem; margin-bottom: 0.5rem;">Select Physical Dining Table</h3>
            <p style="color: var(--text-secondary); font-size: 0.9rem; margin-bottom: 1.25rem;">
                Click any table card to choose where you want to sit:
            </p>

            <div class="tables-grid">
                <% if (tables != null) {
                    for (RestaurantTable t : tables) { %>
                        <div id="table-card-<%= t.getTableId() %>" 
                             class="table-selection-card <%= t.getTableId() == 1 ? "selected" : "" %> <%= "MAINTENANCE".equalsIgnoreCase(t.getStatus()) ? "maintenance" : "" %>"
                             onclick="selectTableCard(<%= t.getTableId() %>, <%= t.getCapacity() %>, '<%= t.getTableNumber() %>')">
                            <div style="font-size: 1.8rem; margin-bottom: 0.25rem;">🪑</div>
                            <div class="table-num"><%= t.getTableNumber() %></div>
                            <div class="table-seats">Capacity: <strong><%= t.getCapacity() %> Seats</strong></div>
                            <span class="table-status-pill status-<%= t.getStatus().toLowerCase() %>">
                                <%= t.getStatus() %>
                            </span>
                        </div>
                <%  }
                } %>
            </div>
        </div>
    </div>

    <!-- User's Existing Reservations -->
    <% if (user != null && userReservations != null && !userReservations.isEmpty()) { %>
        <div style="margin-top: 4rem;">
            <div class="section-tag">Booking History</div>
            <h2 style="font-family: var(--font-heading); font-size: 1.8rem; margin-bottom: 1.5rem;">Your Table Reservations</h2>

            <div class="table-responsive">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Table</th>
                            <th>Date</th>
                            <th>Time</th>
                            <th>Guests</th>
                            <th>Special Requests</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Reservation r : userReservations) { %>
                            <tr>
                                <td>#<%= r.getReservationId() %></td>
                                <td><strong><%= r.getTableNumber() %></strong></td>
                                <td><%= r.getReservationDate() %></td>
                                <td><%= r.getReservationTime() %></td>
                                <td><%= r.getGuests() %> People</td>
                                <td><%= r.getSpecialRequests() != null ? r.getSpecialRequests() : "-" %></td>
                                <td>
                                    <span class="table-status-pill status-<%= r.getStatus().toLowerCase() %>">
                                        <%= r.getStatus() %>
                                    </span>
                                </td>
                                <td>
                                    <% if (!"CANCELLED".equalsIgnoreCase(r.getStatus())) { %>
                                        <form action="<%= request.getContextPath() %>/cancel-reservation" method="post" onsubmit="return confirm('Cancel this reservation?');">
                                            <input type="hidden" name="reservationId" value="<%= r.getReservationId() %>">
                                            <button type="submit" class="btn-danger-sm">Cancel Booking</button>
                                        </form>
                                    <% } else { %>
                                        <span style="color: var(--text-muted); font-size: 0.85rem;">Cancelled</span>
                                    <% } %>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    <% } %>
</div>

<jsp:include page="/common/footer.jsp" />
<script src="<%= request.getContextPath() %>/js/main.js"></script>
<script>
    // Set default date to tomorrow
    var tomorrow = new Date();
    tomorrow.setDate(tomorrow.getDate() + 1);
    var dateInput = document.getElementById('reservationDate');
    if (dateInput) {
        dateInput.value = tomorrow.toISOString().split('T')[0];
        dateInput.min = new Date().toISOString().split('T')[0];
    }
</script>
</body>
</html>
