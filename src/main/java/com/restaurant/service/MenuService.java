package com.restaurant.service;

import com.restaurant.model.MenuItem;
import jakarta.servlet.ServletContext;
import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class MenuService {
    private static MenuService instance;
    private static String FILE_PATH;
    private List<MenuItem> menuItems;

    private MenuService(ServletContext context) {
        menuItems = new ArrayList<>();
        // Kept outside the deployed webapp so menu edits survive a rebuild
        FILE_PATH = ProjectFiles.path("data/menu.txt");
        System.out.println("MenuService: Using file path " + FILE_PATH);
        loadMenuItemsFromFile();
    }

    public static MenuService getInstance(ServletContext context) {
        if (instance == null) {
            instance = new MenuService(context);
        }
        return instance;
    }

    public static MenuService getInstance() {
        if (instance == null) {
            throw new IllegalStateException("MenuService not initialized. Use getInstance(ServletContext) first.");
        }
        return instance;
    }

    public List<MenuItem> getAllMenuItems() {
        return new ArrayList<>(menuItems);
    }

    public MenuItem getMenuItemById(String itemId) {
        for (MenuItem item : menuItems) {
            if (item.getItemId().equals(itemId)) {
                return item;
            }
        }
        return null;
    }

    public void addMenuItem(MenuItem menuItem) {
        menuItems.add(menuItem);
        saveMenuItemsToFile();
    }

    public boolean updateMenuItem(String itemId, MenuItem updatedItem) {
        for (int i = 0; i < menuItems.size(); i++) {
            if (menuItems.get(i).getItemId().equals(itemId)) {
                menuItems.set(i, updatedItem);
                saveMenuItemsToFile();
                return true;
            }
        }
        return false;
    }

    public boolean deleteMenuItem(String itemId) {
        for (int i = 0; i < menuItems.size(); i++) {
            if (menuItems.get(i).getItemId().equals(itemId)) {
                menuItems.remove(i);
                saveMenuItemsToFile();
                return true;
            }
        }
        return false;
    }

    private void loadMenuItemsFromFile() {
        File file = new File(FILE_PATH);
        if (!file.exists()) {
            System.out.println("MenuService: Menu file does not exist at " + FILE_PATH + ". Creating new file.");
            try {
                file.getParentFile().mkdirs(); // Ensure parent directories exist
                file.createNewFile();
            } catch (IOException e) {
                System.err.println("MenuService: Failed to create menu file: " + e.getMessage());
                e.printStackTrace();
            }
            return;
        }

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                MenuItem menuItem = MenuItem.fromString(line);
                if (menuItem != null) {
                    menuItems.add(menuItem);
                }
            }
            System.out.println("MenuService: Loaded " + menuItems.size() + " menu items from file");
        } catch (IOException e) {
            System.err.println("MenuService: Error reading menu file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void saveMenuItemsToFile() {
        File file = new File(FILE_PATH);
        try {
            if (!file.exists()) {
                file.getParentFile().mkdirs(); // Ensure parent directories exist
                file.createNewFile();
            }
            try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
                for (MenuItem menuItem : menuItems) {
                    writer.write(menuItem.toString());
                    writer.newLine();
                }
                System.out.println("MenuService: Saved " + menuItems.size() + " menu items to file");
            }
        } catch (IOException e) {
            System.err.println("MenuService: Error writing menu file at " + FILE_PATH + ": " + e.getMessage());
            e.printStackTrace();
        }
    }
}