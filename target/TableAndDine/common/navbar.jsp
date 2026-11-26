<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tableanddine.model.User, com.tableanddine.model.CartItem, java.util.List" %>
<%
    User currentUser = (User) session.getAttribute("user");
    List<CartItem> navCart = (List<CartItem>) session.getAttribute("cart");
    int cartCount = 0;
    if (navCart != null) {
        for (CartItem ci : navCart) {
            cartCount += ci.getQuantity();
        }
    }
    String currentUri = request.getRequestURI();
%>
<header class="site-header">
    <div class="header-container">
        <a href="<%= request.getContextPath() %>/home" class="brand-logo">
    <span class="logo-icon">🍽️</span>
    <span class="logo-text">
        <span class="brand-name">Table &amp; Dine</span>
        <span class="brand-tagline">Fine Dining &amp; Express Order</span>
    </span>
</a>

        <nav class="main-nav">
            <ul class="nav-links">
                <li><a href="<%= request.getContextPath() %>/home" class="nav-item">Home</a></li>
                <li><a href="<%= request.getContextPath() %>/menu" class="nav-item">Menu</a></li>
                <li><a href="<%= request.getContextPath() %>/reservation" class="nav-item">Table Reservation</a></li>
                <% if (currentUser != null && !currentUser.hasAdminAccess()) { %>
                    <li><a href="<%= request.getContextPath() %>/orders" class="nav-item">My Orders</a></li>
                <% } %>
                <% if (currentUser != null && currentUser.hasAdminAccess()) { %>
                    <li><a href="<%= request.getContextPath() %>/admin/dashboard" class="nav-item admin-link">Admin Portal</a></li>
                <% } %>
            </ul>
        </nav>

        <div class="header-actions">
            <!-- Shopping Cart Button -->
            <a href="<%= request.getContextPath() %>/cart" class="cart-btn" title="View Cart">
                <span class="cart-icon">🛒</span>
                <span class="cart-label">Cart</span>
                <span class="cart-badge"><%= cartCount %></span>
            </a>

            <!-- User Auth Profile -->
            <% if (currentUser != null) { %>
                <div class="user-menu">
                    <span class="user-greeting">
                        👋 Hi, <strong><%= currentUser.getName() %></strong>
                        <% if (currentUser.hasAdminAccess()) { %>
                            <span class="admin-badge">Admin</span>
                        <% } %>
                    </span>
                    <a href="<%= request.getContextPath() %>/logout" class="btn btn-outline-sm">Logout</a>
                </div>
            <% } else { %>
                <div class="auth-buttons">
                    <a href="<%= request.getContextPath() %>/login" class="btn btn-outline">Login</a>
                    <a href="<%= request.getContextPath() %>/register" class="btn btn-primary">Sign Up</a>
                </div>
            <% } %>
        </div>
    </div>
</header>
