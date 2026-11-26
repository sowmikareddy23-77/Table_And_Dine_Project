<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tableanddine.model.MenuItem, com.tableanddine.dao.MenuItemDAO" %>
<%
    List<MenuItem> popularItems = (List<MenuItem>) request.getAttribute("popularItems");
    if (popularItems == null) {
        MenuItemDAO dao = new MenuItemDAO();
        popularItems = dao.getAvailableMenuItems();
        if (popularItems.size() > 6) {
            popularItems = popularItems.subList(0, 6);
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table and Dine – Fine Dining &amp; Express Food Ordering</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<% if (session.getAttribute("successMessage") != null) { %>
    <div class="alert alert-success">
        ✅ <%= session.getAttribute("successMessage") %>
    </div>
    <% session.removeAttribute("successMessage"); %>
<% } %>

<!-- Hero Section -->
<section class="hero-section">
    <div class="hero-container">
        <div class="hero-content">
            <span class="hero-subtitle">✨ Premium Culinary Experience</span>
            <h1 class="hero-title">Where <span>Heritage Flavors</span> Meet Unforgettable Moments.</h1>
            <p class="hero-desc">
                From slow-cooked Awadhi dum biryanis to charcoal-grilled tandoori delicacies, relish royal culinary art prepared fresh daily. Reserve your table or order gourmet meals to your home.
            </p>
            <div class="hero-cta">
                <a href="<%= request.getContextPath() %>/reservation" class="btn btn-primary" style="font-size: 1.05rem; padding: 0.85rem 1.75rem;">
                    🪑 Book a Table Now
                </a>
                <a href="<%= request.getContextPath() %>/menu" class="btn btn-outline" style="color: #FFF; border-color: rgba(255,255,255,0.4); font-size: 1.05rem; padding: 0.85rem 1.75rem;">
                    📖 Explore Menu
                </a>
            </div>
        </div>
        <div class="hero-image-wrapper">
            <img src="https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800&auto=format&fit=crop&q=80" alt="Table and Dine Ambience" class="hero-img">
            <div class="hero-floating-card">
                <span class="floating-icon">⭐</span>
                <div>
                    <strong style="display: block; font-size: 1.1rem; color: #24140E;">4.9 / 5.0 Rating</strong>
                    <span style="font-size: 0.85rem; color: #63534B;">15,000+ Delighted Guests Served</span>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Popular Dishes Section -->
<section class="content-section">
    <div class="section-header">
        <div class="section-tag">Chef's Signatures</div>
        <h2 class="section-title">Most Loved Specialties</h2>
        <p style="color: var(--text-secondary); margin-top: 0.5rem;">Hand-picked signature dishes celebrated by our diners</p>
    </div>

    <div class="food-grid">
        <% if (popularItems != null && !popularItems.isEmpty()) {
            for (MenuItem item : popularItems) { %>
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
                                <input type="hidden" name="redirect" value="home">
                                <button type="submit" class="btn btn-primary btn-sm">
                                    + Add to Cart
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
        <%  }
        } %>
    </div>

    <div style="text-align: center; margin-top: 3rem;">
        <a href="<%= request.getContextPath() %>/menu" class="btn btn-outline" style="padding: 0.75rem 2rem; font-weight: 700;">
            View Full Menu (16+ Items) &rarr;
        </a>
    </div>
</section>

<jsp:include page="/common/footer.jsp" />

</body>
</html>
