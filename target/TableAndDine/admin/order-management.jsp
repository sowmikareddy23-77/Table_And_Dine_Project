<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tableanddine.model.Order, com.tableanddine.model.OrderItem, com.tableanddine.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.hasAdminAccess()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Management – Admin Portal</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; flex-wrap: wrap; gap: 1rem;">
        <div>
            <div class="section-tag">Kitchen &amp; Order Pipeline</div>
            <h1 class="section-title">All Customer Food Orders</h1>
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
                    <th>Order #</th>
                    <th>Customer</th>
                    <th>Timestamp</th>
                    <th>Items Ordered</th>
                    <th>Destination</th>
                    <th>Total</th>
                    <th>Current Status</th>
                    <th>Update Status</th>
                </tr>
            </thead>
            <tbody>
                <% if (orders != null && !orders.isEmpty()) {
                    for (Order o : orders) { %>
                        <tr>
                            <td><strong>#<%= o.getOrderId() %></strong></td>
                            <td>
                                <div><strong><%= o.getCustomerName() %></strong></div>
                                <div style="font-size: 0.8rem; color: var(--text-muted);"><%= o.getCustomerPhone() %></div>
                            </td>
                            <td><%= o.getOrderDate() %></td>
                            <td>
                                <ul style="list-style: none; padding: 0; font-size: 0.85rem;">
                                    <% if (o.getItems() != null) {
                                        for (OrderItem item : o.getItems()) { %>
                                            <li>• <%= item.getQuantity() %>x <%= item.getItemName() %></li>
                                    <%  }
                                    } %>
                                </ul>
                            </td>
                            <td><small><%= o.getDeliveryAddress() %></small></td>
                            <td><strong style="color: var(--primary-orange);">&#8377;<%= o.getTotalAmount() %></strong></td>
                            <td>
                                <span class="table-status-pill status-<%= o.getOrderStatus().toLowerCase() %>">
                                    <%= o.getOrderStatus() %>
                                </span>
                            </td>
                            <td>
                                <form action="<%= request.getContextPath() %>/admin/orders" method="post" style="display: flex; gap: 0.4rem; align-items: center;">
                                    <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                                    <select name="orderStatus" class="form-control" style="padding: 0.25rem 0.5rem; font-size: 0.8rem; width: auto;">
                                        <option value="PENDING" <%= "PENDING".equalsIgnoreCase(o.getOrderStatus()) ? "selected" : "" %>>PENDING</option>
                                        <option value="PREPARING" <%= "PREPARING".equalsIgnoreCase(o.getOrderStatus()) ? "selected" : "" %>>PREPARING</option>
                                        <option value="READY" <%= "READY".equalsIgnoreCase(o.getOrderStatus()) ? "selected" : "" %>>READY</option>
                                        <option value="COMPLETED" <%= "COMPLETED".equalsIgnoreCase(o.getOrderStatus()) ? "selected" : "" %>>COMPLETED</option>
                                        <option value="CANCELLED" <%= "CANCELLED".equalsIgnoreCase(o.getOrderStatus()) ? "selected" : "" %>>CANCELLED</option>
                                    </select>
                                    <button type="submit" class="btn btn-outline-sm" style="padding: 0.25rem 0.6rem;">Set</button>
                                </form>
                            </td>
                        </tr>
                <%  }
                } else { %>
                    <tr>
                        <td colspan="8" style="text-align: center; padding: 2rem;">No orders found in database.</td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="/common/footer.jsp" />
</body>
</html>
