package com.jsp.employee_management_system.Utility;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.nio.charset.StandardCharsets;

public class PasswordHasher {

    /**
     * Hashes a password using SHA-256 with a salt (e.g. employee email).
     */
    public static String hashPassword(String password, String salt) {
        if (password == null) {
            return null;
        }
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            String saltedPassword = password + (salt != null ? salt : "");
            byte[] encodedhash = digest.digest(saltedPassword.getBytes(StandardCharsets.UTF_8));
            
            StringBuilder hexString = new StringBuilder(2 * encodedhash.length);
            for (byte b : encodedhash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) {
                    hexString.append('0');
                }
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 algorithm not found", e);
        }
    }

    /**
     * Checks if a password is already a SHA-256 hash.
     * Prevents double-hashing when saving updates.
     */
    public static boolean isHashed(String password) {
        return password != null && password.matches("^[a-fA-F0-9]{64}$");
    }
}
