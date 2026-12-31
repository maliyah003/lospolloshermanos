package com.restaurant.service;

import com.restaurant.model.User;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class UserService {
    private static final String FILE_PATH = ProjectFiles.path("data/users.txt");
    private static UserService instance;
    private final List<User> users;

    private UserService() {
        users = new ArrayList<>();
        File file = new File(FILE_PATH);
        try {
            String absolutePath = file.getAbsolutePath();
            System.out.println("Resolved absolute user file path: " + absolutePath);
            if (!file.exists()) {
                file.getParentFile().mkdirs();
                file.createNewFile();
                System.out.println("Created new user file at: " + absolutePath);
            } else {
                System.out.println("User file already exists at: " + absolutePath);
                loadUsersFromFile();
            }
        } catch (IOException e) {
            System.err.println("Failed to create or access user file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public static synchronized UserService getInstance() {
        if (instance == null) {
            instance = new UserService();
        }
        return instance;
    }

    private void loadUsersFromFile() {
        try (BufferedReader reader = new BufferedReader(new FileReader(FILE_PATH))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    User user = User.fromString(line);
                    if (user != null) {
                        users.add(user);
                    }
                }
            }
            System.out.println("Loaded users from file: " + users.size());
        } catch (IOException e) {
            System.err.println("Failed to read from user file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void saveUsersToFile() {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (User user : users) {
                writer.write(user.toString());
                writer.newLine();
            }
            System.out.println("Saved users to file: " + users.size());
        } catch (IOException e) {
            System.err.println("Failed to write to user file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public List<User> getAllUsers() {
        return new ArrayList<>(users);
    }

    public User getUserByUsername(String username) {
        for (User user : users) {
            if (user.getUsername().equals(username)) {
                return user;
            }
        }
        return null;
    }

    public boolean authenticateUser(String username, String password) {
        User user = getUserByUsername(username);
        return user != null && user.getPassword().equals(password);
    }

    public boolean addUser(User user) {
        if (getUserByUsername(user.getUsername()) != null) {
            return false; // User already exists
        }
        users.add(user);
        saveUsersToFile();
        return true;
    }

    public boolean updateUser(User updatedUser) {
        for (int i = 0; i < users.size(); i++) {
            if (users.get(i).getUsername().equals(updatedUser.getUsername())) {
                users.set(i, updatedUser);
                saveUsersToFile();
                return true;
            }
        }
        return false;
    }

    public boolean deleteUser(String username) {
        for (int i = 0; i < users.size(); i++) {
            if (users.get(i).getUsername().equals(username)) {
                users.remove(i);
                saveUsersToFile();
                return true;
            }
        }
        return false;
    }
}