package com.tableanddine.servlet;

import com.tableanddine.dao.OrderDAO;
import com.tableanddine.model.CartItem;
import com.tableanddine.model.Order;
import com.tableanddine.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // Enforce login for placing order
        if (user == null) {
            session.setAttribute("errorMessage", "Please log in or register before checking out.");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/menu");
            return;
        }

        String deliveryAddress = request.getParameter("deliveryAddress");
        String paymentMethod = request.getParameter("paymentMethod");

        if (deliveryAddress == null || deliveryAddress.trim().isEmpty()) {
            deliveryAddress = "Dine-In Table Order / Takeaway Counter";
        }
        if (paymentMethod == null || paymentMethod.trim().isEmpty()) {
            paymentMethod = "Cash on Delivery / Pay at Counter";
        }

        BigDecimal subtotal = BigDecimal.ZERO;
        for (CartItem ci : cart) {
            subtotal = subtotal.add(ci.getTotalPrice());
        }
        BigDecimal tax = subtotal.multiply(new BigDecimal("0.05"));
        BigDecimal grandTotal = subtotal.add(tax);

        Order order = new Order();
        order.setUserId(user.getUserId());
        order.setTotalAmount(grandTotal);
        order.setDeliveryAddress(deliveryAddress.trim());
        order.setPaymentMethod(paymentMethod.trim());

        int orderId = orderDAO.createOrder(order, cart);

        if (orderId > 0) {
            cart.clear(); // Empty cart
            session.setAttribute("successMessage", "Order #" + orderId + " placed successfully! Our chefs are preparing your delicious meal.");
            response.sendRedirect(request.getContextPath() + "/orders");
        } else {
            session.setAttribute("errorMessage", "Failed to place order due to a database issue. Please try again.");
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }
}
