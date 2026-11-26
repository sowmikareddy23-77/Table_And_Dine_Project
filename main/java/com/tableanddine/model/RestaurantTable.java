package com.tableanddine.model;

import java.io.Serializable;

/**
 * Represents a physical dining table in the restaurant.
 * Demonstrates Encapsulation.
 */
public class RestaurantTable implements Serializable {
    private static final long serialVersionUID = 1L;

    private int tableId;
    private String tableNumber;
    private int capacity;
    private String status; // 'AVAILABLE', 'OCCUPIED', 'RESERVED', 'MAINTENANCE'

    public RestaurantTable() {
    }

    public RestaurantTable(int tableId, String tableNumber, int capacity, String status) {
        this.tableId = tableId;
        this.tableNumber = tableNumber;
        this.capacity = capacity;
        this.status = status;
    }

    public int getTableId() {
        return tableId;
    }

    public void setTableId(int tableId) {
        this.tableId = tableId;
    }

    public String getTableNumber() {
        return tableNumber;
    }

    public void setTableNumber(String tableNumber) {
        this.tableNumber = tableNumber;
    }

    public int getCapacity() {
        return capacity;
    }

    public void setCapacity(int capacity) {
        this.capacity = capacity;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
