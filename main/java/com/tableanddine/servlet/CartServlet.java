package com.tableanddine.servlet;

import com.tableanddine.dao.MenuItemDAO;
import com.tableanddine.model.CartItem;
import com.tableanddine.model.MenuItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuItemDAO menuItemDAO = new MenuItemDAO();

    @Override
    @SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }

        BigDecimal subtotal = calculateSubtotal(cart);
        BigDecimal tax = subtotal.multiply(new BigDecimal("0.05")); // 5% GST
        BigDecimal grandTotal = subtotal.add(tax);

        request.setAttribute("subtotal", subtotal);
        request.setAttribute("tax", tax);
        request.setAttribute("grandTotal", grandTotal);

        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String itemIdStr = request.getParameter("itemId");

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }

        if (itemIdStr != null) {
            try {
                int itemId = Integer.parseInt(itemIdStr);

                if ("add".equalsIgnoreCase(action)) {
                    boolean found = false;
                    for (CartItem ci : cart) {
                        if (ci.getMenuItem().getItemId() == itemId) {
                            ci.setQuantity(ci.getQuantity() + 1);
                            found = true;
                            break;
                        }
                    }
                    if (!found) {
                        MenuItem item = menuItemDAO.getMenuItemById(itemId);
                        if (item != null && item.isAvailability()) {
                            cart.add(new CartItem(item, 1));
                        }
                    }
                } else if ("increase".equalsIgnoreCase(action)) {
                    for (CartItem ci : cart) {
                        if (ci.getMenuItem().getItemId() == itemId) {
                            ci.setQuantity(ci.getQuantity() + 1);
                            break;
                        }
                    }
                } else if ("decrease".equalsIgnoreCase(action)) {
                    for (int i = 0; i < cart.size(); i++) {
                        CartItem ci = cart.get(i);
                        if (ci.getMenuItem().getItemId() == itemId) {
                            if (ci.getQuantity() > 1) {
                                ci.setQuantity(ci.getQuantity() - 1);
                            } else {
                                cart.remove(i);
                            }
                            break;
                        }
                    }
                } else if ("remove".equalsIgnoreCase(action)) {
                    cart.removeIf(ci -> ci.getMenuItem().getItemId() == itemId);
                }
            } catch (NumberFormatException ignored) {}
        } else if ("clear".equalsIgnoreCase(action)) {
            cart.clear();
        }

        String redirect = request.getParameter("redirect");
        if ("menu".equalsIgnoreCase(redirect)) {
            response.sendRedirect(request.getContextPath() + "/menu");
        } else {
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }

    private BigDecimal calculateSubtotal(List<CartItem> cart) {
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem ci : cart) {
            total = total.add(ci.getTotalPrice());
        }
        return total;
    }
}
