package com.restaurant.model;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.UUID;

public class Feedback {
    private String feedbackId;
    private String username;
    private String comment;
    private int rating;
    private String date;

    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    public Feedback(String username, String comment, int rating) {
        this.feedbackId = UUID.randomUUID().toString(); // Generate unique ID
        this.username = username;
        this.comment = comment;
        this.rating = rating;
        this.date = LocalDate.now().format(DATE_FORMATTER);
    }

    // Getters and Setters
    public String getFeedbackId() {
        return feedbackId;
    }

    public void setFeedbackId(String feedbackId) {
        this.feedbackId = feedbackId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

    // Escape special characters (like commas) in the fields
    private String escape(String input) {
        if (input == null) return "";
        return input.replace(",", "\\,").replace("\n", "\\n");
    }

    // Unescape special characters when loading
    private String unescape(String input) {
        if (input == null) return "";
        return input.replace("\\,", ",").replace("\\n", "\n");
    }

    @Override
    public String toString() {
        return escape(feedbackId) + "," + escape(username) + "," + escape(comment) + "," + rating + "," + date;
    }

    public static Feedback fromString(String line) {
        try {
            String[] parts = splitWithEscaping(line);
            if (parts.length != 5) { // Updated to expect 5 parts due to feedbackId
                System.err.println("Invalid feedback data format: " + line);
                return null;
            }
            String feedbackId = parts[0];
            String username = parts[1];
            String comment = parts[2];
            int rating = Integer.parseInt(parts[3]);
            String date = parts[4];
            Feedback feedback = new Feedback(username, comment, rating);
            feedback.setFeedbackId(feedbackId);
            feedback.setDate(date);
            return feedback;
        } catch (Exception e) {
            System.err.println("Error parsing feedback data: " + line + ", " + e.getMessage());
            return null;
        }
    }

    // Custom split method to handle escaped commas
    private static String[] splitWithEscaping(String line) {
        java.util.List<String> parts = new java.util.ArrayList<>();
        StringBuilder currentPart = new StringBuilder();
        boolean escaped = false;

        for (int i = 0; i < line.length(); i++) {
            char c = line.charAt(i);
            if (c == '\\' && i + 1 < line.length() && (line.charAt(i + 1) == ',' || line.charAt(i + 1) == 'n')) {
                escaped = true;
                i++; // Skip the escape character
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
        parts.add(currentPart.toString()); // Add the last part
        return parts.toArray(new String[0]);
    }
}