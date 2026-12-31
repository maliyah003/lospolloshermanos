package com.restaurant.service;

import com.restaurant.model.Admin;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class AdminService {
    private static final String FILE_PATH = ProjectFiles.path("data/admins.txt");
    private static AdminService instance;
    private final List<Admin> admins;

    private AdminService() {
        admins = new ArrayList<>();
        File file = new File(FILE_PATH);
        try {
            String absolutePath = file.getAbsolutePath();
            System.out.println("Resolved absolute admin file path: " + absolutePath);
            if (!file.exists()) {
                file.getParentFile().mkdirs();
                file.createNewFile();
                System.out.println("Created new admin file at: " + absolutePath);
                Admin defaultAdmin = new Admin("admin", "admin123", "Administrator", "admin@lospollos.com", "super_admin");
                admins.add(defaultAdmin);
                saveAdminsToFile();
            } else {
                System.out.println("Admin file already exists at: " + absolutePath);
                loadAdminsFromFile();
            }
        } catch (IOException e) {
            System.err.println("Failed to create or access admin file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public static synchronized AdminService getInstance() {
        if (instance == null) {
            instance = new AdminService();
        }
        return instance;
    }

    private void loadAdminsFromFile() {
        try (BufferedReader reader = new BufferedReader(new FileReader(FILE_PATH))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    Admin admin = Admin.fromString(line);
                    if (admin != null) {
                        admins.add(admin);
                    }
                }
            }
            System.out.println("Loaded admins from file: " + admins.size());
        } catch (IOException e) {
            System.err.println("Failed to read from admin file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void saveAdminsToFile() {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (Admin admin : admins) {
                writer.write(admin.toString());
                writer.newLine();
            }
            System.out.println("Saved admins to file: " + admins.size());
        } catch (IOException e) {
            System.err.println("Failed to write to admin file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public List<Admin> getAllAdmins() {
        return new ArrayList<>(admins);
    }

    public Admin getAdminByUsername(String username) {
        for (Admin admin : admins) {
            if (admin.getUsername().equals(username)) {
                return admin;
            }
        }
        return null;
    }

    public boolean authenticateAdmin(String username, String password) {
        Admin admin = getAdminByUsername(username);
        return admin != null && admin.getPassword().equals(password);
    }

    public boolean addAdmin(Admin admin) {
        if (getAdminByUsername(admin.getUsername()) != null) {
            return false; // Admin already exists
        }
        admins.add(admin);
        saveAdminsToFile();
        return true;
    }

    public boolean updateAdmin(Admin updatedAdmin) {
        for (int i = 0; i < admins.size(); i++) {
            if (admins.get(i).getUsername().equals(updatedAdmin.getUsername())) {
                admins.set(i, updatedAdmin);
                saveAdminsToFile();
                return true;
            }
        }
        return false;
    }

    public boolean deleteAdmin(String username) {
        for (int i = 0; i < admins.size(); i++) {
            if (admins.get(i).getUsername().equals(username)) {
                admins.remove(i);
                saveAdminsToFile();
                return true;
            }
        }
        return false;
    }
}