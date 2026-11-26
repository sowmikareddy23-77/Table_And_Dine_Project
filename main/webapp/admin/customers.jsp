<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tableanddine.model.Customer, com.tableanddine.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.hasAdminAccess()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Customer> customers = (List<Customer>) request.getAttribute("customers");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Roster – Admin Portal</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; flex-wrap: wrap; gap: 1rem;">
        <div>
            <div class="section-tag">User Registry</div>
            <h1 class="section-title">Registered Restaurant Diners</h1>
        </div>
        <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-outline-sm">&larr; Back to Dashboard</a>
    </div>

    <div class="table-responsive">
        <table class="data-table">
            <thead>
                <tr>
                    <th>Customer ID</th>
                    <th>Full Name</th>
                    <th>Email Address</th>
                    <th>Phone Number</th>
                    <th>Role Privilege</th>
                    <th>Member Since</th>
                </tr>
            </thead>
            <tbody>
                <% if (customers != null) {
                    for (Customer c : customers) { %>
                        <tr>
                            <td>#<%= c.getUserId() %></td>
                            <td><strong><%= c.getName() %></strong></td>
                            <td><%= c.getEmail() %></td>
                            <td><%= c.getPhone() %></td>
                            <td><span class="table-status-pill status-available"><%= c.getRoleTitle() %></span></td>
                            <td><%= c.getCreatedAt() %></td>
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
