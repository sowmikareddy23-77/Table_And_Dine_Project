<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tableanddine.model.RestaurantTable, com.tableanddine.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.hasAdminAccess()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<RestaurantTable> tables = (List<RestaurantTable>) request.getAttribute("tables");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table Management – Admin Portal</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; flex-wrap: wrap; gap: 1rem;">
        <div>
            <div class="section-tag">Floor Plan Admin</div>
            <h1 class="section-title">Manage Restaurant Dining Tables</h1>
        </div>
        <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-outline-sm">&larr; Back to Dashboard</a>
    </div>

    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success">
            ✅ <%= session.getAttribute("successMessage") %>
        </div>
        <% session.removeAttribute("successMessage"); %>
    <% } %>

    <!-- Add Table Form -->
    <div class="form-card" style="margin: 0 0 2.5rem 0; max-width: 100%;">
        <h3 style="font-family: var(--font-heading); margin-bottom: 1.25rem;">+ Add New Physical Table</h3>
        <form action="<%= request.getContextPath() %>/admin/tables" method="post">
            <input type="hidden" name="action" value="add">

            <div style="display: grid; grid-template-columns: 2fr 1fr 1fr auto; gap: 1rem; align-items: end;">
                <div class="form-group" style="margin: 0;">
                    <label>Table Number / Location Label</label>
                    <input type="text" name="tableNumber" class="form-control" placeholder="e.g. T-11 (Rooftop Deck)" required>
                </div>
                <div class="form-group" style="margin: 0;">
                    <label>Max Guest Capacity</label>
                    <input type="number" min="1" max="30" name="capacity" class="form-control" value="4" required>
                </div>
                <div class="form-group" style="margin: 0;">
                    <label>Status</label>
                    <select name="status" class="form-control">
                        <option value="AVAILABLE" selected>AVAILABLE</option>
                        <option value="OCCUPIED">OCCUPIED</option>
                        <option value="RESERVED">RESERVED</option>
                        <option value="MAINTENANCE">MAINTENANCE</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary" style="height: 44px;">
                    Add Table
                </button>
            </div>
        </form>
    </div>

    <!-- Tables List -->
    <div class="table-responsive">
        <table class="data-table">
            <thead>
                <tr>
                    <th>Table ID</th>
                    <th>Table Number / Name</th>
                    <th>Seat Capacity</th>
                    <th>Operational Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% if (tables != null) {
                    for (RestaurantTable t : tables) { %>
                        <tr>
                            <td>#<%= t.getTableId() %></td>
                            <td><strong><%= t.getTableNumber() %></strong></td>
                            <td><%= t.getCapacity() %> Guests</td>
                            <td>
                                <span class="table-status-pill status-<%= t.getStatus().toLowerCase() %>">
                                    <%= t.getStatus() %>
                                </span>
                            </td>
                            <td>
                                <form action="<%= request.getContextPath() %>/admin/tables" method="post" style="display: inline-flex; gap: 0.5rem; align-items: center;">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="tableId" value="<%= t.getTableId() %>">
                                    <input type="hidden" name="tableNumber" value="<%= t.getTableNumber() %>">
                                    <input type="hidden" name="capacity" value="<%= t.getCapacity() %>">
                                    <select name="status" class="form-control" style="padding: 0.25rem 0.5rem; font-size: 0.8rem; width: auto;">
                                        <option value="AVAILABLE" <%= "AVAILABLE".equalsIgnoreCase(t.getStatus()) ? "selected" : "" %>>AVAILABLE</option>
                                        <option value="OCCUPIED" <%= "OCCUPIED".equalsIgnoreCase(t.getStatus()) ? "selected" : "" %>>OCCUPIED</option>
                                        <option value="RESERVED" <%= "RESERVED".equalsIgnoreCase(t.getStatus()) ? "selected" : "" %>>RESERVED</option>
                                        <option value="MAINTENANCE" <%= "MAINTENANCE".equalsIgnoreCase(t.getStatus()) ? "selected" : "" %>>MAINTENANCE</option>
                                    </select>
                                    <button type="submit" class="btn btn-outline-sm" style="padding: 0.25rem 0.6rem;">Update</button>
                                </form>
                                <form action="<%= request.getContextPath() %>/admin/tables" method="post" onsubmit="return confirm('Delete this table?');" style="display: inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="tableId" value="<%= t.getTableId() %>">
                                    <button type="submit" class="btn-danger-sm">Delete</button>
                                </form>
                            </td>
                        </tr>
                <%  }
                } %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="/common/footer.jsp" />
</body>
</html>
