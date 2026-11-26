package com.tableanddine.model;

/**
 * Customer class extending User.
 * 
 * OOP CONCEPTS DEMONSTRATED:
 * 1. Inheritance: Extends base User class ('is-a' relationship).
 * 2. Polymorphism: Overrides abstract methods getRoleTitle() and hasAdminAccess().
 */
public class Customer extends User {
    private static final long serialVersionUID = 1L;

    public Customer() {
        super();
        setRole("CUSTOMER");
    }

    public Customer(int userId, String name, String email, String phone, String password) {
        super(userId, name, email, phone, password, "CUSTOMER");
    }

    @Override
    public String getRoleTitle() {
        return "Customer / Valued Patron";
    }

    @Override
    public boolean hasAdminAccess() {
        return false;
    }
}
