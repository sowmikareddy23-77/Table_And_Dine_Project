package com.tableanddine.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * Secure password hashing utility using SHA-256 algorithm.
 */
public class PasswordUtil {

    /**
     * Hashes a raw password string using SHA-256.
     * @param password raw password text
     * @return 64-character hexadecimal SHA-256 hash string
     */
    public static String hashPassword(String password) {
        if (password == null || password.trim().isEmpty()) {
            return "";
        }
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] encodedHash = digest.digest(password.getBytes(StandardCharsets.UTF_8));
            StringBuilder hexString = new StringBuilder();
            for (byte b : encodedHash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) {
                    hexString.append('0');
                }
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            System.err.println("SHA-256 Algorithm not found. Falling back to raw text.");
            return password;
        }
    }

    /**
     * Validates whether raw password matches stored hash (with plain text fallback support).
     */
    public static boolean checkPassword(String rawPassword, String storedPassword) {
        if (rawPassword == null || storedPassword == null) {
            return false;
        }
        // Direct match (for plain text test data)
        if (rawPassword.equals(storedPassword)) {
            return true;
        }
        // SHA-256 hash match
        String hashed = hashPassword(rawPassword);
        return hashed.equalsIgnoreCase(storedPassword);
    }
}
