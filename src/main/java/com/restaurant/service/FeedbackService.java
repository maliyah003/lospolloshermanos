package com.restaurant.service;

import com.restaurant.model.Feedback;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class FeedbackService {
    private static FeedbackService instance;
    private static final String FILE_PATH = ProjectFiles.path("src/main/webapp/WEB-INF/data/feedbacks.txt");
    private List<Feedback> feedbacks;

    private FeedbackService() {
        feedbacks = new ArrayList<>();
        loadFeedbacksFromFile();
    }

    public static FeedbackService getInstance() {
        if (instance == null) {
            instance = new FeedbackService();
        }
        return instance;
    }

    public List<Feedback> getAllFeedbacks() {
        return new ArrayList<>(feedbacks);
    }

    public List<Feedback> getFeedbacksByUsername(String username) {
        List<Feedback> userFeedbacks = new ArrayList<>();
        for (Feedback feedback : feedbacks) {
            if (feedback.getUsername().equals(username)) {
                userFeedbacks.add(feedback);
            }
        }
        return userFeedbacks;
    }

    public Feedback getFeedbackById(String feedbackId) {
        for (Feedback feedback : feedbacks) {
            if (feedback.getFeedbackId().equals(feedbackId)) {
                return feedback;
            }
        }
        return null;
    }

    public void addFeedback(Feedback feedback) {
        feedbacks.add(feedback);
        saveFeedbacksToFile();
    }

    public boolean updateFeedback(String feedbackId, Feedback updatedFeedback) {
        for (int i = 0; i < feedbacks.size(); i++) {
            if (feedbacks.get(i).getFeedbackId().equals(feedbackId)) {
                feedbacks.set(i, updatedFeedback);
                saveFeedbacksToFile();
                return true;
            }
        }
        return false;
    }

    public boolean deleteFeedback(String feedbackId) {
        for (int i = 0; i < feedbacks.size(); i++) {
            if (feedbacks.get(i).getFeedbackId().equals(feedbackId)) {
                feedbacks.remove(i);
                saveFeedbacksToFile();
                return true;
            }
        }
        return false;
    }

    private void loadFeedbacksFromFile() {
        File file = new File(FILE_PATH);
        if (!file.exists()) {
            System.out.println("FeedbackService: Feedback file does not exist at " + FILE_PATH);
            return;
        }

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                Feedback feedback = Feedback.fromString(line);
                if (feedback != null) {
                    feedbacks.add(feedback);
                }
            }
            System.out.println("FeedbackService: Loaded " + feedbacks.size() + " feedbacks from file");
        } catch (IOException e) {
            System.err.println("FeedbackService: Error reading feedback file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void saveFeedbacksToFile() {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH))) {
            for (Feedback feedback : feedbacks) {
                writer.write(feedback.toString());
                writer.newLine();
            }
            System.out.println("FeedbackService: Saved " + feedbacks.size() + " feedbacks to file");
        } catch (IOException e) {
            System.err.println("FeedbackService: Error writing feedback file: " + e.getMessage());
            e.printStackTrace();
        }
    }
}