<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tableanddine.model.User, com.tableanddine.model.Order, com.tableanddine.model.Reservation, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.hasAdminAccess()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    int totalCustomers = (Integer) request.getAttribute("totalCustomers");
    int totalMenuItems = (Integer) request.getAttribute("totalMenuItems");
    int totalOrders = (Integer) request.getAttribute("totalOrders");
    int totalReservations = (Integer) request.getAttribute("totalReservations");
    int totalTables = (Integer) request.getAttribute("totalTables");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard – Table and Dine</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body style="background: #F8F5F0;">

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem; flex-wrap: wrap; gap: 1rem;">
        <div>
            <div class="section-tag">Management Console</div>
            <h1 class="section-title">Restaurant Administrator Portal</h1>
        </div>
        <div style="display: flex; gap: 0.75rem;">
            <a href="<%= request.getContextPath() %>/admin/menu" class="btn btn-outline-sm">🍱 Menu Items</a>
            <a href="<%= request.getContextPath() %>/admin/tables" class="btn btn-outline-sm">🪑 Tables</a>
            <a href="<%= request.getContextPath() %>/admin/orders" class="btn btn-outline-sm">🍲 Orders</a>
            <a href="<%= request.getContextPath() %>/admin/reservations" class="btn btn-outline-sm">📅 Reservations</a>
            <a href="<%= request.getContextPath() %>/admin/customers" class="btn btn-outline-sm">👥 Customers</a>
        </div>
    </div>

    <!-- KPI Metric Cards Grid -->
    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1.5rem; margin-bottom: 3rem;">
        <div class="form-card" style="margin: 0; padding: 1.5rem; text-align: center; border-top: 4px solid #D9531E;">
            <span style="font-size: 2rem;">👥</span>
            <div style="font-size: 2rem; font-weight: 800; color: var(--text-primary); margin: 0.25rem 0;"><%= totalCustomers %></div>
            <div style="font-size: 0.85rem; color: var(--text-secondary); font-weight: 600;">Registered Customers</div>
        </div>

        <div class="form-card" style="margin: 0; padding: 1.5rem; text-align: center; border-top: 4px solid #1B4332;">
            <span style="font-size: 2rem;">🍽️</span>
            <div style="font-size: 2rem; font-weight: 800; color: var(--text-primary); margin: 0.25rem 0;"><%= totalMenuItems %></div>
            <div style="font-size: 0.85rem; color: var(--text-secondary); font-weight: 600;">Active Menu Items</div>
        </div>

        <div class="form-card" style="margin: 0; padding: 1.5rem; text-align: center; border-top: 4px solid #D97706;">
            <span style="font-size: 2rem;">📦</span>
            <div style="font-size: 2rem; font-weight: 800; color: var(--text-primary); margin: 0.25rem 0;"><%= totalOrders %></div>
            <div style="font-size: 0.85rem; color: var(--text-secondary); font-weight: 600;">Total Orders Placed</div>
        </div>

        <div class="form-card" style="margin: 0; padding: 1.5rem; text-align: center; border-top: 4px solid #2563EB;">
            <span style="font-size: 2rem;">📅</span>
            <div style="font-size: 2rem; font-weight: 800; color: var(--text-primary); margin: 0.25rem 0;"><%= totalReservations %></div>
            <div style="font-size: 0.85rem; color: var(--text-secondary); font-weight: 600;">Total Table Bookings</div>
        </div>

        <div class="form-card" style="margin: 0; padding: 1.5rem; text-align: center; border-top: 4px solid #7C3AED;">
            <span style="font-size: 2rem;">🪑</span>
            <div style="font-size: 2rem; font-weight: 800; color: var(--text-primary); margin: 0.25rem 0;"><%= totalTables %></div>
            <div style="font-size: 0.85rem; color: var(--text-secondary); font-weight: 600;">Restaurant Tables</div>
        </div>
    </div>

    <!-- Quick Operations Shortcuts -->
    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1.5rem;">
        <div class="form-card" style="margin: 0;">
            <h3 style="font-family: var(--font-heading); margin-bottom: 0.75rem;">🍱 Menu Item Management</h3>
            <p style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 1.25rem;">
                Add new appetizers, curries, biryanis or drinks. Update prices, descriptions, and toggle kitchen availability.
            </p>
            <a href="<%= request.getContextPath() %>/admin/menu" class="btn btn-primary btn-sm">Launch Menu Editor &rarr;</a>
        </div>

        <div class="form-card" style="margin: 0;">
            <h3 style="font-family: var(--font-heading); margin-bottom: 0.75rem;">🪑 Restaurant Tables</h3>
            <p style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 1.25rem;">
                Add physical dining tables, configure guest capacities, and change operating statuses (Available / Maintenance).
            </p>
            <a href="<%= request.getContextPath() %>/admin/tables" class="btn btn-primary btn-sm">Manage Tables &rarr;</a>
        </div>

        <div class="form-card" style="margin: 0;">
            <h3 style="font-family: var(--font-heading); margin-bottom: 0.75rem;">🍲 Live Orders &amp; Kitchen</h3>
            <p style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 1.25rem;">
                Inspect pending food orders, update statuses across lifecycle (Pending &rarr; Preparing &rarr; Ready &rarr; Completed).
            </p>
            <a href="<%= request.getContextPath() %>/admin/orders" class="btn btn-primary btn-sm">Process Orders &rarr;</a>
        </div>
    </div>
</div>

<jsp:include page="/common/footer.jsp" />
</body>
</html>
