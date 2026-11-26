<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login – Table and Dine</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section" style="padding: 3rem 1.5rem;">
    <div class="form-card">
        <h1 class="form-title">Welcome Back</h1>
        <p class="form-subtitle">Sign in to access your orders, bookings, and privileges</p>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-error" style="margin: 0 0 1.5rem 0;">
                ⚠️ <%= request.getAttribute("errorMessage") %>
            </div>
        <% } %>
        <% if (request.getParameter("loggedOut") != null) { %>
            <div class="alert alert-success" style="margin: 0 0 1.5rem 0;">
                👋 You have been safely logged out.
            </div>
        <% } %>

        <!-- Demo Fast Login Box for College Evaluators & Students -->
        <div class="demo-credentials-box">
            <div class="demo-title">⚡ College Demo Quick-Fill Credentials</div>
            <p style="font-size: 0.8rem; color: #78350F; margin-bottom: 0.75rem;">Click a button below to automatically populate valid database credentials for instant evaluation:</p>
            <div class="demo-btn-group">
                <button type="button" class="btn btn-outline-sm" onclick="fillAdminCredentials()" style="background: #FFFFFF;">
                    👑 Admin (admin@tableanddine.com)
                </button>
                <button type="button" class="btn btn-outline-sm" onclick="fillCustomerCredentials()" style="background: #FFFFFF;">
                    👤 Customer (rahul@gmail.com)
                </button>
            </div>
        </div>

        <form action="<%= request.getContextPath() %>/login" method="post">
            <div class="form-group">
                <label for="loginEmail">Email Address</label>
                <input type="email" id="loginEmail" name="email" class="form-control" placeholder="name@example.com" required>
            </div>

            <div class="form-group">
                <label for="loginPassword">Password</label>
                <input type="password" id="loginPassword" name="password" class="form-control" placeholder="••••••••" required>
            </div>

            <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem; padding: 0.85rem;">
                Sign In to Account
            </button>
        </form>

        <div style="text-align: center; margin-top: 1.5rem; font-size: 0.9rem; color: var(--text-secondary);">
            Don't have an account yet? <a href="<%= request.getContextPath() %>/register" style="color: var(--primary-orange); font-weight: 700;">Create Customer Account</a>
        </div>
    </div>
</div>

<jsp:include page="/common/footer.jsp" />
<script src="<%= request.getContextPath() %>/js/main.js"></script>
</body>
</html>
