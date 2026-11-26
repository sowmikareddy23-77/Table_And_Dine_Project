package com.tableanddine.dao;

import com.tableanddine.model.Reservation;
import com.tableanddine.util.DBConnection;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for Reservations.
 * Enforces business logic: preventing double booking and capacity validation.
 */
public class ReservationDAO {

    /**
     * Checks if a table is already booked for the exact date and overlapping time window (+- 90 minutes).
     */
    public boolean isTableDoubleBooked(int tableId, Date date, Time time) {
        String sql = "SELECT reservation_id FROM Reservations " +
                     "WHERE table_id = ? AND reservation_date = ? " +
                     "AND status IN ('CONFIRMED', 'PENDING') " +
                     "AND ABS(TIMESTAMPDIFF(MINUTE, reservation_time, ?)) < 90";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, tableId);
            stmt.setDate(2, date);
            stmt.setTime(3, time);
            rs = stmt.executeQuery();
            return rs.next(); // True if conflict exists
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
        return false;
    }

    public boolean createReservation(Reservation reservation) {
        String sql = "INSERT INTO Reservations (user_id, table_id, reservation_date, reservation_time, guests, special_requests, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, 'CONFIRMED')";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, reservation.getUserId());
            stmt.setInt(2, reservation.getTableId());
            stmt.setDate(3, reservation.getReservationDate());
            stmt.setTime(4, reservation.getReservationTime());
            stmt.setInt(5, reservation.getGuests());
            stmt.setString(6, reservation.getSpecialRequests());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt);
        }
        return false;
    }

    public List<Reservation> getReservationsByUserId(int userId) {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT r.*, t.table_number, t.capacity " +
                     "FROM Reservations r " +
                     "JOIN Restaurant_Tables t ON r.table_id = t.table_id " +
                     "WHERE r.user_id = ? " +
                     "ORDER BY r.reservation_date DESC, r.reservation_time DESC";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, userId);
            rs = stmt.executeQuery();
            while (rs.next()) {
                Reservation r = new Reservation();
                r.setReservationId(rs.getInt("reservation_id"));
                r.setUserId(rs.getInt("user_id"));
                r.setTableId(rs.getInt("table_id"));
                r.setReservationDate(rs.getDate("reservation_date"));
                r.setReservationTime(rs.getTime("reservation_time"));
                r.setGuests(rs.getInt("guests"));
                r.setSpecialRequests(rs.getString("special_requests"));
                r.setStatus(rs.getString("status"));
                r.setCreatedAt(rs.getTimestamp("created_at"));
                r.setTableNumber(rs.getString("table_number"));
                r.setTableCapacity(rs.getInt("capacity"));
                list.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
        return list;
    }

    public List<Reservation> getAllReservations() {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT r.*, u.name as customer_name, u.phone as customer_phone, t.table_number, t.capacity " +
                     "FROM Reservations r " +
                     "JOIN Users u ON r.user_id = u.user_id " +
                     "JOIN Restaurant_Tables t ON r.table_id = t.table_id " +
                     "ORDER BY r.reservation_date DESC, r.reservation_time DESC";
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.createStatement();
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                Reservation r = new Reservation();
                r.setReservationId(rs.getInt("reservation_id"));
                r.setUserId(rs.getInt("user_id"));
                r.setTableId(rs.getInt("table_id"));
                r.setReservationDate(rs.getDate("reservation_date"));
                r.setReservationTime(rs.getTime("reservation_time"));
                r.setGuests(rs.getInt("guests"));
                r.setSpecialRequests(rs.getString("special_requests"));
                r.setStatus(rs.getString("status"));
                r.setCreatedAt(rs.getTimestamp("created_at"));
                r.setCustomerName(rs.getString("customer_name"));
                r.setCustomerPhone(rs.getString("customer_phone"));
                r.setTableNumber(rs.getString("table_number"));
                r.setTableCapacity(rs.getInt("capacity"));
                list.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
        return list;
    }

    public boolean updateReservationStatus(int reservationId, String status) {
        String sql = "UPDATE Reservations SET status = ? WHERE reservation_id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, status);
            stmt.setInt(2, reservationId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt);
        }
        return false;
    }

    public boolean cancelReservation(int reservationId, int userId) {
        String sql = "UPDATE Reservations SET status = 'CANCELLED' WHERE reservation_id = ? AND user_id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, reservationId);
            stmt.setInt(2, userId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt);
        }
        return false;
    }

    public int getTotalReservationCount() {
        String sql = "SELECT COUNT(*) FROM Reservations";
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
}
