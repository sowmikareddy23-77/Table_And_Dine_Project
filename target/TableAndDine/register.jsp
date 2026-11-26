<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Registration – Table and Dine</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">
</head>
<body>

<jsp:include page="/common/navbar.jsp" />

<div class="content-section" style="padding: 3rem 1.5rem;">
    <div class="form-card">
        <h1 class="form-title">Join Table &amp; Dine</h1>
        <p class="form-subtitle">Create your customer account to reserve tables and place food orders</p>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-error" style="margin: 0 0 1.5rem 0;">
                ⚠️ <%= request.getAttribute("errorMessage") %>
            </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/register" method="post">
            <div class="form-group">
                <label for="regName">Full Name</label>
                <input type="text" id="regName" name="name" class="form-control" placeholder="e.g. Sameeksha Reddy" required>
            </div>

            <div class="form-group">
                <label for="regEmail">Email Address</label>
                <input type="email" id="regEmail" name="email" class="form-control" placeholder="e.g. sameeksha@example.com" required>
            </div>

            <div class="form-group">
                <label for="regPhone">Phone Number</label>
                <input type="tel" id="regPhone" name="phone" class="form-control" placeholder="e.g. 9876543210" required>
            </div>

            <div class="form-group">
                <label for="regPassword">Password</label>
                <input type="password" id="regPassword" name="password" class="form-control" placeholder="Minimum 6 characters" required>
            </div>

            <div class="form-group">
                <label for="regConfirmPassword">Confirm Password</label>
                <input type="password" id="regConfirmPassword" name="confirmPassword" class="form-control" placeholder="Repeat your password" required>
            </div>

            <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem; padding: 0.85rem;">
                Complete Registration
            </button>
        </form>

        <div style="text-align: center; margin-top: 1.5rem; font-size: 0.9rem; color: var(--text-secondary);">
            Already have an account? <a href="<%= request.getContextPath() %>/login" style="color: var(--primary-orange); font-weight: 700;">Sign In</a>
        </div>
    </div>
</div>

<jsp:include page="/common/footer.jsp" />
<script src="<%= request.getContextPath() %>/js/main.js"></script>
</body>
</html>
