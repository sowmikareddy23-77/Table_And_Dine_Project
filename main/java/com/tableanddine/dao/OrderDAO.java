package com.tableanddine.dao;

import com.tableanddine.model.CartItem;
import com.tableanddine.model.Order;
import com.tableanddine.model.OrderItem;
import com.tableanddine.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for Food Orders and Order Items.
 * Uses JDBC transactions (commit / rollback) for atomic consistency.
 */
public class OrderDAO {

    /**
     * Atomically creates an Order and its line items inside a single JDBC transaction.
     */
    public int createOrder(Order order, List<CartItem> cartItems) {
        String insertOrderSql = "INSERT INTO Orders (user_id, total_amount, order_status, delivery_address, payment_method) VALUES (?, ?, 'PENDING', ?, ?)";
        String insertItemSql = "INSERT INTO Order_Items (order_id, item_id, quantity, price) VALUES (?, ?, ?, ?)";

        Connection conn = null;
        PreparedStatement orderStmt = null;
        PreparedStatement itemStmt = null;
        ResultSet rs = null;
        int orderId = -1;

        try {
            conn = DBConnection.getConnection();
            // Start Transaction
            conn.setAutoCommit(false);

            orderStmt = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS);
            orderStmt.setInt(1, order.getUserId());
            orderStmt.setBigDecimal(2, order.getTotalAmount());
            orderStmt.setString(3, order.getDeliveryAddress());
            orderStmt.setString(4, order.getPaymentMethod());
            orderStmt.executeUpdate();

            rs = orderStmt.getGeneratedKeys();
            if (rs.next()) {
                orderId = rs.getInt(1);
            } else {
                conn.rollback();
                return -1;
            }

            itemStmt = conn.prepareStatement(insertItemSql);
            for (CartItem ci : cartItems) {
                itemStmt.setInt(1, orderId);
                itemStmt.setInt(2, ci.getMenuItem().getItemId());
                itemStmt.setInt(3, ci.getQuantity());
                itemStmt.setBigDecimal(4, ci.getMenuItem().getPrice());
                itemStmt.addBatch();
            }
            itemStmt.executeBatch();

            // Commit Transaction
            conn.commit();
            return orderId;

        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback(); // Rollback if any failure occurs
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
        } finally {
            try {
                if (conn != null) conn.setAutoCommit(true);
            } catch (SQLException ignored) {}
            if (rs != null) try { rs.close(); } catch (SQLException ignored) {}
            if (orderStmt != null) try { orderStmt.close(); } catch (SQLException ignored) {}
            if (itemStmt != null) try { itemStmt.close(); } catch (SQLException ignored) {}
            if (conn != null) try { conn.close(); } catch (SQLException ignored) {}
        }
        return -1;
    }

    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM Orders WHERE user_id = ? ORDER BY order_date DESC";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, userId);
            rs = stmt.executeQuery();
            while (rs.next()) {
                Order order = mapOrder(rs);
                order.setItems(getOrderItems(order.getOrderId(), conn));
                list.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
        return list;
    }

    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT o.*, u.name as customer_name, u.email as customer_email, u.phone as customer_phone " +
                     "FROM Orders o " +
                     "JOIN Users u ON o.user_id = u.user_id " +
                     "ORDER BY o.order_date DESC";
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.createStatement();
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                Order order = mapOrder(rs);
                order.setCustomerName(rs.getString("customer_name"));
                order.setCustomerEmail(rs.getString("customer_email"));
                order.setCustomerPhone(rs.getString("customer_phone"));
                order.setItems(getOrderItems(order.getOrderId(), conn));
                list.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
        return list;
    }

    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE Orders SET order_status = ? WHERE order_id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, status);
            stmt.setInt(2, orderId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt);
        }
        return false;
    }

    public int getTotalOrderCount() {
        String sql = "SELECT COUNT(*) FROM Orders";
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            conn = DBConnection.getConnection();
            stmt = conn.createStatement();
            rs = stmt.executeQuery(sql);
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
        return 0;
    }

    private List<OrderItem> getOrderItems(int orderId, Connection conn) throws SQLException {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT oi.*, m.item_name, m.image, m.category " +
                     "FROM Order_Items oi " +
                     "JOIN Menu_Items m ON oi.item_id = m.item_id " +
                     "WHERE oi.order_id = ?";
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, orderId);
            rs = stmt.executeQuery();
            while (rs.next()) {
                OrderItem oi = new OrderItem();
                oi.setOrderItemId(rs.getInt("order_item_id"));
                oi.setOrderId(rs.getInt("order_id"));
                oi.setItemId(rs.getInt("item_id"));
                oi.setQuantity(rs.getInt("quantity"));
                oi.setPrice(rs.getBigDecimal("price"));
                oi.setItemName(rs.getString("item_name"));
                oi.setItemImage(rs.getString("image"));
                oi.setCategory(rs.getString("category"));
                items.add(oi);
            }
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException ignored) {}
            if (stmt != null) try { stmt.close(); } catch (SQLException ignored) {}
        }
        return items;
    }

    private Order mapOrder(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setOrderId(rs.getInt("order_id"));
        o.setUserId(rs.getInt("user_id"));
        o.setOrderDate(rs.getTimestamp("order_date"));
        o.setTotalAmount(rs.getBigDecimal("total_amount"));
        o.setOrderStatus(rs.getString("order_status"));
        o.setDeliveryAddress(rs.getString("delivery_address"));
        o.setPaymentMethod(rs.getString("payment_method"));
        return o;
    }
}
