<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.math.BigDecimal, com.tableanddine.model.CartItem, com.tableanddine.model.User" %>
<%
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    BigDecimal subtotal = (BigDecimal) request.getAttribute("subtotal");
    BigDecimal tax = (BigDecimal) request.getAttribute("tax");
    BigDecimal grandTotal = (BigDecimal) request.getAttribute("grandTotal");
    User user = (User) session.getAttribute("user");

    if (subtotal == null) {
        subtotal = BigDecimal.ZERO;
        if (cart != null) {
            for (CartItem ci : cart) subtotal = subtotal.add(ci.getTotalPrice());
        }
        tax = subtotal.multiply(new BigDecimal("0.05"));
        grandTotal = subtotal.add(tax);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart – Table and Dine</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div class="section-header" style="text-align: left; margin-bottom: 2rem;">
        <div class="section-tag">Order Summary</div>
        <h1 class="section-title">Your Dining Cart</h1>
    </div>

    <% if (cart == null || cart.isEmpty()) { %>
        <div class="form-card" style="text-align: center; padding: 4rem 2rem;">
            <div style="font-size: 3.5rem; margin-bottom: 1rem;">🛒</div>
            <h2>Your cart is currently empty</h2>
            <p style="color: var(--text-secondary); margin: 0.75rem 0 2rem;">Browse our handcrafted menu and add delicious food items to place an order.</p>
            <a href="<%= request.getContextPath() %>/menu" class="btn btn-primary" style="padding: 0.75rem 2rem;">
                Browse Menu
            </a>
        </div>
    <% } else { %>
        <div style="display: grid; grid-template-columns: 1.8fr 1.2fr; gap: 2.5rem; align-items: start;">
            <!-- Cart Items Table -->
            <div class="table-responsive" style="margin: 0;">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Item</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Total</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (CartItem ci : cart) { %>
                            <tr>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 0.85rem;">
                                        <img src="<%= ci.getMenuItem().getImage() %>" alt="<%= ci.getMenuItem().getItemName() %>" style="width: 48px; height: 48px; object-fit: cover; border-radius: 8px;">
                                        <div>
                                            <strong><%= ci.getMenuItem().getItemName() %></strong>
                                            <div style="font-size: 0.8rem; color: var(--text-muted);"><%= ci.getMenuItem().getCategory() %></div>
                                        </div>
                                    </div>
                                </td>
                                <td>&#8377;<%= ci.getMenuItem().getPrice() %></td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 0.5rem;">
                                        <form action="<%= request.getContextPath() %>/cart" method="post" style="display: inline;">
                                            <input type="hidden" name="action" value="decrease">
                                            <input type="hidden" name="itemId" value="<%= ci.getMenuItem().getItemId() %>">
                                            <button type="submit" class="btn btn-outline-sm" style="padding: 0.15rem 0.65rem;">-</button>
                                        </form>
                                        <strong style="min-width: 20px; text-align: center;"><%= ci.getQuantity() %></strong>
                                        <form action="<%= request.getContextPath() %>/cart" method="post" style="display: inline;">
                                            <input type="hidden" name="action" value="increase">
                                            <input type="hidden" name="itemId" value="<%= ci.getMenuItem().getItemId() %>">
                                            <button type="submit" class="btn btn-outline-sm" style="padding: 0.15rem 0.65rem;">+</button>
                                        </form>
                                    </div>
                                </td>
                                <td><strong>&#8377;<%= ci.getTotalPrice() %></strong></td>
                                <td>
                                    <form action="<%= request.getContextPath() %>/cart" method="post" style="display: inline;">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="itemId" value="<%= ci.getMenuItem().getItemId() %>">
                                        <button type="submit" class="btn-danger-sm" title="Remove Item">✕</button>
                                    </form>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>

            <!-- Checkout Box -->
            <div class="form-card" style="margin: 0; padding: 2rem;">
                <h3 style="font-family: var(--font-heading); font-size: 1.4rem; margin-bottom: 1.25rem;">Order Breakdown</h3>
                <div style="display: flex; justify-content: space-between; margin-bottom: 0.75rem; color: var(--text-secondary);">
                    <span>Subtotal:</span>
                    <strong>&#8377;<%= subtotal %></strong>
                </div>
                <div style="display: flex; justify-content: space-between; margin-bottom: 1.25rem; color: var(--text-secondary);">
                    <span>Restaurant GST (5%):</span>
                    <strong>&#8377;<%= tax %></strong>
                </div>
                <div style="display: flex; justify-content: space-between; padding-top: 1rem; border-top: 2px dashed var(--border-color); margin-bottom: 1.75rem; font-size: 1.3rem;">
                    <strong>Grand Total:</strong>
                    <strong style="color: var(--primary-orange);">&#8377;<%= grandTotal %></strong>
                </div>

                <form action="<%= request.getContextPath() %>/checkout" method="post">
                    <div class="form-group">
                        <label for="deliveryAddress">Table Number / Delivery Address</label>
                        <textarea id="deliveryAddress" name="deliveryAddress" class="form-control" rows="2" placeholder="e.g. Table T-04 (Dine-In) or Flat 204, MG Road (Home Delivery)" required></textarea>
                    </div>

                    <div class="form-group">
                        <label for="paymentMethod">Payment Method</label>
                        <select id="paymentMethod" name="paymentMethod" class="form-control">
                            <option value="Cash on Delivery">Cash on Delivery / Pay at Counter</option>
                            <option value="UPI / QR Code">UPI / QR Code at Table</option>
                            <option value="Credit / Debit Card">Credit / Debit Card POS</option>
                        </select>
                    </div>

                    <% if (user == null) { %>
                        <div class="alert alert-error" style="margin: 1rem 0; font-size: 0.85rem;">
                            ⚠️ You must be logged in to confirm your order.
                        </div>
                        <a href="<%= request.getContextPath() %>/login" class="btn btn-primary" style="width: 100%; padding: 0.85rem;">
                            Log In to Place Order
                        </a>
                    <% } else { %>
                        <button type="submit" class="btn btn-primary" style="width: 100%; padding: 0.85rem; font-size: 1.05rem;">
                            ✅ Confirm &amp; Place Order (&#8377;<%= grandTotal %>)
                        </button>
                    <% } %>
                </form>
            </div>
        </div>
    <% } %>
</div>

<jsp:include page="/common/footer.jsp" />
</body>
</html>
