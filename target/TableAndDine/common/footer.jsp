<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="site-footer">
    <div class="footer-container">
        <div class="footer-col">
            <div class="footer-brand">
                <span class="footer-logo">🍽️</span>
                <h3>Table &amp; Dine</h3>
            </div>
            <p class="footer-desc">
                Experience authentic culinary craftsmanship, artisanal handi dum preparations, and warm hospitality. Reserve your table or order fresh gourmet meals directly to your door.
            </p>
            <div class="footer-socials">
                <span>Facebook</span> • <span>Instagram</span> • <span>Google Reviews</span>
            </div>
        </div>

        <div class="footer-col">
            <h4>Quick Navigation</h4>
            <ul class="footer-links">
                <li><a href="<%= request.getContextPath() %>/home">Home</a></li>
                <li><a href="<%= request.getContextPath() %>/menu">Our Delicacies</a></li>
                <li><a href="<%= request.getContextPath() %>/reservation">Book a Table</a></li>
                <li><a href="<%= request.getContextPath() %>/cart">Shopping Cart</a></li>
                <li><a href="<%= request.getContextPath() %>/login">Sign In / Register</a></li>
            </ul>
        </div>

        <div class="footer-col">
            <h4>Restaurant Hours</h4>
            <ul class="footer-hours">
                <li><span>Monday – Friday:</span> <strong>11:30 AM – 11:00 PM</strong></li>
                <li><span>Saturday – Sunday:</span> <strong>11:00 AM – 11:30 PM</strong></li>
                <li><span>Lunch Buffet:</span> <strong>12:00 PM – 03:30 PM</strong></li>
                <li><span>Dinner Seating:</span> <strong>07:00 PM – 11:00 PM</strong></li>
            </ul>
        </div>

        <div class="footer-col">
            <h4>Contact &amp; Location</h4>
            <p class="contact-line">📍 45 Heritage Avenue, Connaught Place, New Delhi</p>
            <p class="contact-line">📞 Reservations: +91 98765 43210</p>
            <p class="contact-line">✉️ reservations@tableanddine.com</p>
            <div class="college-project-tag">
                DBMS &amp; OOP College Project • Java, JSP, Servlets, JDBC, MySQL
            </div>
        </div>
    </div>

    <div class="footer-bottom">
        <div class="footer-bottom-container">
            <p>&copy; <%= java.time.Year.now().getValue() %> Table and Dine Restaurant. All Rights Reserved.</p>
            <p>Designed for Academic Excellence &amp; Production Demonstration.</p>
        </div>
    </div>
</footer>
