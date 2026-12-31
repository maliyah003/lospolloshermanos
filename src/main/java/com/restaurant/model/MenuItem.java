package com.restaurant.model;

import java.util.UUID;

public class MenuItem {
    private String itemId;
    private String name;
    private double price;
    private String category;
    private String description;

    public MenuItem(String name, double price, String category, String description) {
        this.itemId = UUID.randomUUID().toString();
        this.name = name;
        this.price = price;
        this.category = category;
        this.description = description;
    }

    // Getters and Setters
    public String getItemId() {
        return itemId;
    }

    public void setItemId(String itemId) {
        this.itemId = itemId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    // Escape special characters
    private String escape(String input) {
        if (input == null) return "";
        return input.replace(",", "\\,").replace("\n", "\\n");
    }

    // Unescape special characters
    private String unescape(String input) {
        if (input == null) return "";
        return input.replace("\\,", ",").replace("\\n", "\n");
    }

    @Override
    public String toString() {
        return escape(itemId) + "," + escape(name) + "," + price + "," + escape(category) + "," + escape(description);
    }

    public static MenuItem fromString(String line) {
        try {
            String[] parts = splitWithEscaping(line);
            if (parts.length != 5) {
                System.err.println("Invalid menu item data format: " + line);
                return null;
            }
            String itemId = parts[0];
            String name = parts[1];
            double price = Double.parseDouble(parts[2]);
            String category = parts[3];
            String description = parts[4];
            MenuItem menuItem = new MenuItem(name, price, category, description);
            menuItem.setItemId(itemId);
            return menuItem;
        } catch (Exception e) {
            System.err.println("Error parsing menu item data: " + line + ", " + e.getMessage());
            return null;
        }
    }

    private static String[] splitWithEscaping(String line) {
        java.util.List<String> parts = new java.util.ArrayList<>();
        StringBuilder currentPart = new StringBuilder();
        boolean escaped = false;

        for (int i = 0; i < line.length(); i++) {
            char c = line.charAt(i);
            if (c == '\\' && i + 1 < line.length() && (line.charAt(i + 1) == ',' || line.charAt(i + 1) == 'n')) {
                escaped = true;
                i++;
                if (line.charAt(i) == ',') {
                    currentPart.append(",");
                } else if (line.charAt(i) == 'n') {
                    currentPart.append("\n");
                }
                continue;
            }
            if (c == ',' && !escaped) {
                parts.add(currentPart.toString());
                currentPart = new StringBuilder();
            } else {
                currentPart.append(c);
            }
            escaped = false;
        }
        parts.add(currentPart.toString());
        return parts.toArray(new String[0]);
    }
}