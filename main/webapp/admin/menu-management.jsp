<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tableanddine.model.MenuItem, com.tableanddine.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.hasAdminAccess()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<MenuItem> items = (List<MenuItem>) request.getAttribute("menuItems");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu Management – Admin Portal</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; flex-wrap: wrap; gap: 1rem;">
        <div>
            <div class="section-tag">Catalog Admin</div>
            <h1 class="section-title">Manage Food &amp; Drink Items</h1>
        </div>
        <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-outline-sm">&larr; Back to Dashboard</a>
    </div>

    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success">
            ✅ <%= session.getAttribute("successMessage") %>
        </div>
        <% session.removeAttribute("successMessage"); %>
    <% } %>

    <!-- Add Item Form -->
    <div class="form-card" style="margin: 0 0 2.5rem 0; max-width: 100%;">
        <h3 style="font-family: var(--font-heading); margin-bottom: 1.25rem;">+ Add New Menu Item</h3>
        <form action="<%= request.getContextPath() %>/admin/menu" method="post">
            <input type="hidden" name="action" value="add">

            <div style="display: grid; grid-template-columns: 2fr 1fr 1fr; gap: 1rem;">
                <div class="form-group">
                    <label>Item Name</label>
                    <input type="text" name="itemName" class="form-control" placeholder="e.g. Garlic Naan" required>
                </div>
                <div class="form-group">
                    <label>Category</label>
                    <select name="category" class="form-control" required>
                        <option value="Starters">Starters</option>
                        <option value="Main Course">Main Course</option>
                        <option value="Biryani">Biryani</option>
                        <option value="Desserts">Desserts</option>
                        <option value="Beverages">Beverages</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Price (&#8377;)</label>
                    <input type="number" step="0.50" name="price" class="form-control" placeholder="180.00" required>
                </div>
            </div>

            <div class="form-group">
                <label>Description</label>
                <input type="text" name="description" class="form-control" placeholder="Brief enticing food description..." required>
            </div>

            <div style="display: grid; grid-template-columns: 3fr 1fr; gap: 1rem;">
                <div class="form-group">
                    <label>Image URL (Unsplash or Static Link)</label>
                    <input type="url" name="image" class="form-control" value="https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=500&auto=format&fit=crop&q=60" required>
                </div>
                <div class="form-group">
                    <label>Initial Availability</label>
                    <select name="availability" class="form-control">
                        <option value="true" selected>Available In Kitchen</option>
                        <option value="false">Sold Out / Hidden</option>
                    </select>
                </div>
            </div>

            <button type="submit" class="btn btn-primary" style="margin-top: 0.5rem;">
                Save Food Item to Database
            </button>
        </form>
    </div>

    <!-- Menu Items Table -->
    <div class="table-responsive">
        <table class="data-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Dish</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Availability</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% if (items != null) {
                    for (MenuItem item : items) { %>
                        <tr>
                            <td>#<%= item.getItemId() %></td>
                            <td>
                                <div style="display: flex; align-items: center; gap: 0.75rem;">
                                    <img src="<%= item.getImage() %>" alt="<%= item.getItemName() %>" style="width: 40px; height: 40px; object-fit: cover; border-radius: 6px;">
                                    <div>
                                        <strong><%= item.getItemName() %></strong>
                                        <div style="font-size: 0.75rem; color: var(--text-muted);"><%= item.getDescription() %></div>
                                    </div>
                                </div>
                            </td>
                            <td><span class="table-status-pill status-available"><%= item.getCategory() %></span></td>
                            <td><strong>&#8377;<%= item.getPrice() %></strong></td>
                            <td>
                                <form action="<%= request.getContextPath() %>/admin/menu" method="post" style="display: inline;">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
                                    <input type="hidden" name="status" value="<%= !item.isAvailability() %>">
                                    <button type="submit" class="btn btn-outline-sm" style="font-size: 0.75rem; padding: 0.2rem 0.5rem; background: <%= item.isAvailability() ? "#DEF7EC" : "#FDE8E8" %>; color: <%= item.isAvailability() ? "#03543F" : "#9B1C1C" %>;">
                                        <%= item.isAvailability() ? "In Stock" : "Sold Out" %>
                                    </button>
                                </form>
                            </td>
                            <td>
                                <form action="<%= request.getContextPath() %>/admin/menu" method="post" onsubmit="return confirm('Delete this menu item from database?');" style="display: inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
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
