package com.tableanddine.model;

/**
 * Admin class extending User.
 * 
 * OOP CONCEPTS DEMONSTRATED:
 * 1. Inheritance: Extends base User class.
 * 2. Polymorphism: Overrides getRoleTitle() and hasAdminAccess() to grant administrative powers.
 */
public class Admin extends User {
    private static final long serialVersionUID = 1L;

    public Admin() {
        super();
        setRole("ADMIN");
    }

    public Admin(int userId, String name, String email, String phone, String password) {
        super(userId, name, email, phone, password, "ADMIN");
    }

    @Override
    public String getRoleTitle() {
        return "Restaurant General Administrator";
    }

    @Override
    public boolean hasAdminAccess() {
        return true;
    }
}
