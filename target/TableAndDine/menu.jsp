<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tableanddine.model.MenuItem, com.tableanddine.dao.MenuItemDAO" %>
<%
    String selectedCategory = (String) request.getAttribute("selectedCategory");
    if (selectedCategory == null) selectedCategory = "All";

    List<MenuItem> items = (List<MenuItem>) request.getAttribute("menuItems");
    if (items == null) {
        MenuItemDAO dao = new MenuItemDAO();
        if ("All".equalsIgnoreCase(selectedCategory)) {
            items = dao.getAvailableMenuItems();
        } else {
            items = dao.getMenuItemsByCategory(selectedCategory);
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurant Menu – Table and Dine</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div class="section-header">
        <div class="section-tag">Culinary Selection</div>
        <h1 class="section-title">Explore Our Gourmet Menu</h1>
        <p style="color: var(--text-secondary); margin-top: 0.5rem;">Authentic flavors crafted with fresh farm-sourced ingredients and aromatic ground spices</p>
    </div>

    <!-- Category Filter Tabs -->
    <div class="menu-filter-nav">
        <a href="<%= request.getContextPath() %>/menu?category=All" class="filter-tab <%= "All".equalsIgnoreCase(selectedCategory) ? "active" : "" %>">
            🍽️ All Dishes
        </a>
        <a href="<%= request.getContextPath() %>/menu?category=Starters" class="filter-tab <%= "Starters".equalsIgnoreCase(selectedCategory) ? "active" : "" %>">
            🍢 Starters
        </a>
        <a href="<%= request.getContextPath() %>/menu?category=Main Course" class="filter-tab <%= "Main Course".equalsIgnoreCase(selectedCategory) ? "active" : "" %>">
            🍲 Main Course
        </a>
        <a href="<%= request.getContextPath() %>/menu?category=Biryani" class="filter-tab <%= "Biryani".equalsIgnoreCase(selectedCategory) ? "active" : "" %>">
            🍚 Biryani
        </a>
        <a href="<%= request.getContextPath() %>/menu?category=Desserts" class="filter-tab <%= "Desserts".equalsIgnoreCase(selectedCategory) ? "active" : "" %>">
            🍮 Desserts
        </a>
        <a href="<%= request.getContextPath() %>/menu?category=Beverages" class="filter-tab <%= "Beverages".equalsIgnoreCase(selectedCategory) ? "active" : "" %>">
            🥤 Beverages
        </a>
    </div>

    <!-- Menu Cards Grid -->
    <div class="food-grid">
        <% if (items != null && !items.isEmpty()) {
            for (MenuItem item : items) { %>
                <div class="food-card">
                    <div class="food-img-wrapper">
                        <img src="<%= item.getImage() %>" alt="<%= item.getItemName() %>" class="food-img">
                        <span class="food-category-badge"><%= item.getCategory() %></span>
                    </div>
                    <div class="food-content">
                        <h3 class="food-title"><%= item.getItemName() %></h3>
                        <p class="food-desc"><%= item.getDescription() %></p>
                        <div class="food-footer">
                            <span class="food-price">&#8377;<%= item.getPrice() %></span>
                            <form action="<%= request.getContextPath() %>/cart" method="post" style="display: inline;">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
                                <input type="hidden" name="redirect" value="menu">
                                <button type="submit" class="btn btn-primary btn-sm">
                                    + Add to Cart
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
        <%  }
        } else { %>
            <div style="grid-column: 1 / -1; text-align: center; padding: 4rem 1rem; color: var(--text-muted);">
                <h3>No dishes found in this category right now.</h3>
            </div>
        <% } %>
    </div>
</div>

<jsp:include page="/common/footer.jsp" />
</body>
</html>
