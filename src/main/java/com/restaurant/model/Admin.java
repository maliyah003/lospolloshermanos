package com.restaurant.model;

public class Admin {
    private String username;
    private String password;
    private String fullName;
    private String email;
    private String role;

    public Admin() {}

    public Admin(String username, String password, String fullName, String email, String role) {
        this.username = username;
        this.password = password;
        this.fullName = fullName;
        this.email = email;
        this.role = role;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    @Override
    public String toString() {
        return username + "," + password + "," + fullName + "," + (email != null ? email : "") + "," + role;
    }

    public static Admin fromString(String line) {
        try {
            String[] parts = line.split(",");
            if (parts.length != 5) {
                throw new IllegalArgumentException("Invalid admin format: " + line);
            }
            String username = parts[0].trim();
            String password = parts[1].trim();
            String fullName = parts[2].trim();
            String email = parts[3].trim();
            String role = parts[4].trim();

            if (username.isEmpty() || password.isEmpty() || fullName.isEmpty()) {
                throw new IllegalArgumentException("Admin fields cannot be empty: " + line);
            }
            return new Admin(username, password, fullName, email, role);
        } catch (Exception e) {
            System.err.println("Error parsing admin: " + e.getMessage());
            return null; // Skip invalid entries
        }
    }
}