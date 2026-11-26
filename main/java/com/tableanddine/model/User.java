package com.tableanddine.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 * Abstract Base Class representing a User in the Table and Dine System.
 * 
 * OOP CONCEPTS DEMONSTRATED:
 * 1. Abstraction: Cannot be directly instantiated. Defines the contract for all users.
 * 2. Encapsulation: Private member variables with public getter and setter methods.
 */
public abstract class User implements Serializable {
    private static final long serialVersionUID = 1L;

    // Encapsulated private attributes
    private int userId;
    private String name;
    private String email;
    private String phone;
    private String password;
    private String role;
    private Timestamp createdAt;

    // Default Constructor
    public User() {
    }

    // Parameterized Constructor (Constructor Overloading)
    public User(int userId, String name, String email, String phone, String password, String role) {
        this.userId = userId;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.password = password;
        this.role = role;
    }

    // Abstract method to be overridden by subclasses (Polymorphism)
    public abstract String getRoleTitle();

    // Abstract method determining privileges
    public abstract boolean hasAdminAccess();

    // Getters and Setters (Encapsulation)
    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
