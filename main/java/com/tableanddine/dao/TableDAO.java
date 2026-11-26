package com.tableanddine.dao;

import com.tableanddine.model.RestaurantTable;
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
 * Data Access Object for Restaurant Tables.
 */
public class TableDAO {

    public List<RestaurantTable> getAllTables() {
        List<RestaurantTable> list = new ArrayList<>();
        String sql = "SELECT * FROM Restaurant_Tables ORDER BY capacity ASC, table_number ASC";
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.createStatement();
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                list.add(new RestaurantTable(
                    rs.getInt("table_id"),
                    rs.getString("table_number"),
                    rs.getInt("capacity"),
                    rs.getString("status")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
        return list;
    }

    public RestaurantTable getTableById(int tableId) {
        String sql = "SELECT * FROM Restaurant_Tables WHERE table_id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, tableId);
            rs = stmt.executeQuery();
            if (rs.next()) {
                return new RestaurantTable(
                    rs.getInt("table_id"),
                    rs.getString("table_number"),
                    rs.getInt("capacity"),
                    rs.getString("status")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
        return null;
    }

    /**
     * Returns tables that have sufficient capacity and are not double booked for the requested date and time slot.
     */
    public List<RestaurantTable> getAvailableTablesForSlot(Date date, Time time, int guests) {
        List<RestaurantTable> list = new ArrayList<>();
        // Table capacity must be >= guests and not booked within +- 90 minutes on the same date
        String sql = "SELECT * FROM Restaurant_Tables t " +
                     "WHERE t.capacity >= ? AND t.status != 'MAINTENANCE' " +
                     "AND t.table_id NOT IN (" +
                     "    SELECT r.table_id FROM Reservations r " +
                     "    WHERE r.reservation_date = ? " +
                     "    AND r.status IN ('CONFIRMED', 'PENDING') " +
                     "    AND ABS(TIMESTAMPDIFF(MINUTE, r.reservation_time, ?)) < 90" +
                     ") ORDER BY t.capacity ASC";

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, guests);
            stmt.setDate(2, date);
            stmt.setTime(3, time);
            rs = stmt.executeQuery();
            while (rs.next()) {
                list.add(new RestaurantTable(
                    rs.getInt("table_id"),
                    rs.getString("table_number"),
                    rs.getInt("capacity"),
                    rs.getString("status")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt, rs);
        }
        return list;
    }

    public boolean addTable(RestaurantTable table) {
        String sql = "INSERT INTO Restaurant_Tables (table_number, capacity, status) VALUES (?, ?, ?)";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, table.getTableNumber());
            stmt.setInt(2, table.getCapacity());
            stmt.setString(3, table.getStatus() != null ? table.getStatus() : "AVAILABLE");
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt);
        }
        return false;
    }

    public boolean updateTable(RestaurantTable table) {
        String sql = "UPDATE Restaurant_Tables SET table_number = ?, capacity = ?, status = ? WHERE table_id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, table.getTableNumber());
            stmt.setInt(2, table.getCapacity());
            stmt.setString(3, table.getStatus());
            stmt.setInt(4, table.getTableId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt);
        }
        return false;
    }

    public boolean deleteTable(int tableId) {
        String sql = "DELETE FROM Restaurant_Tables WHERE table_id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnection.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, tableId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.close(conn, stmt);
        }
        return false;
    }

    public int getTotalTableCount() {
        String sql = "SELECT COUNT(*) FROM Restaurant_Tables";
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
