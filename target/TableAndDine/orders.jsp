<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tableanddine.model.Order, com.tableanddine.model.OrderItem, com.tableanddine.dao.OrderDAO, com.tableanddine.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    if (orders == null && user != null) {
        OrderDAO dao = new OrderDAO();
        orders = dao.getOrdersByUserId(user.getUserId());
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders – Table and Dine</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div class="section-header" style="text-align: left;">
        <div class="section-tag">Order History</div>
        <h1 class="section-title">Your Food Orders</h1>
    </div>

    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success">
            ✅ <%= session.getAttribute("successMessage") %>
        </div>
        <% session.removeAttribute("successMessage"); %>
    <% } %>

    <% if (orders == null || orders.isEmpty()) { %>
        <div class="form-card" style="text-align: center; padding: 4rem 2rem;">
            <div style="font-size: 3.5rem; margin-bottom: 1rem;">🍲</div>
            <h2>You haven't placed any food orders yet</h2>
            <p style="color: var(--text-secondary); margin: 0.75rem 0 2rem;">Explore our royal culinary menu and order authentic delicacies right now.</p>
            <a href="<%= request.getContextPath() %>/menu" class="btn btn-primary">
                Order Food Now
            </a>
        </div>
    <% } else { %>
        <div style="display: flex; flex-direction: column; gap: 2rem;">
            <% for (Order o : orders) { %>
                <div class="form-card" style="margin: 0; max-width: 100%; padding: 1.75rem;">
                    <div style="display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid var(--border-light); padding-bottom: 1rem; margin-bottom: 1rem; flex-wrap: wrap; gap: 1rem;">
                        <div>
                            <span style="font-size: 1.15rem; font-weight: 800; font-family: var(--font-heading);">
                                Order #<%= o.getOrderId() %>
                            </span>
                            <span style="font-size: 0.85rem; color: var(--text-muted); margin-left: 0.75rem;">
                                Placed on: <%= o.getOrderDate() %>
                            </span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 1rem;">
                            <span class="table-status-pill status-<%= o.getOrderStatus().toLowerCase() %>" style="font-size: 0.85rem; padding: 0.35rem 0.85rem;">
                                <%= o.getOrderStatus() %>
                            </span>
                            <strong style="font-size: 1.25rem; color: var(--primary-orange);">&#8377;<%= o.getTotalAmount() %></strong>
                        </div>
                    </div>

                    <div style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 1rem;">
                        📍 <strong>Destination:</strong> <%= o.getDeliveryAddress() %> &nbsp;|&nbsp; 💳 <strong>Payment:</strong> <%= o.getPaymentMethod() %>
                    </div>

                    <!-- Line Items Table -->
                    <div class="table-responsive" style="margin: 0;">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Item</th>
                                    <th>Category</th>
                                    <th>Quantity</th>
                                    <th>Price</th>
                                    <th>Subtotal</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (o.getItems() != null) {
                                    for (OrderItem item : o.getItems()) { %>
                                        <tr>
                                            <td><strong><%= item.getItemName() %></strong></td>
                                            <td><%= item.getCategory() %></td>
                                            <td><%= item.getQuantity() %></td>
                                            <td>&#8377;<%= item.getPrice() %></td>
                                            <td>&#8377;<%= item.getSubtotal() %></td>
                                        </tr>
                                <%  }
                                } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            <% } %>
        </div>
    <% } %>
</div>

<jsp:include page="/common/footer.jsp" />
</body>
</html>
