package com.restaurant.model;

public class User {
    private String username;
    private String password;
    private String fullName;
    private String email;
    private String phone;

    public User() {}

    public User(String username, String password, String fullName, String email, String phone) {
        this.username = username;
        this.password = password;
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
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

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    @Override
    public String toString() {
        return username + "," + password + "," + fullName + "," + email + "," + phone;
    }

    public static User fromString(String line) {
        try {
            String[] parts = line.split(",");
            if (parts.length != 5) {
                throw new IllegalArgumentException("Invalid user format: " + line);
            }
            String username = parts[0].trim();
            String password = parts[1].trim();
            String fullName = parts[2].trim();
            String email = parts[3].trim();
            String phone = parts[4].trim();
            
            if (username.isEmpty() || password.isEmpty() || fullName.isEmpty()) {
                throw new IllegalArgumentException("User fields cannot be empty: " + line);
            }
            return new User(username, password, fullName, email, phone);
        } catch (Exception e) {
            System.err.println("Error parsing user: " + e.getMessage());
            return null; // Skip invalid entries
        }
    }
}
