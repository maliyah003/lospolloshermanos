package com.restaurant.service;

import com.restaurant.model.Reservation;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationService {
    private static final String FILE_PATH = "/Users/mac/Documents/Y1S2/OOP/RestaurantTableReservationPlatform/data/reservations.txt";

    public ReservationService() {
        File file = new File(FILE_PATH);
        try {
            String absolutePath = file.getAbsolutePath();
            System.out.println("Resolved absolute file path: " + absolutePath);
            System.out.println("Attempting to access file at: " + absolutePath);
            if (!file.exists()) {
                file.getParentFile().mkdirs();
                file.createNewFile();
                System.out.println("Created new file at: " + absolutePath);
            } else {
                System.out.println("File already exists at: " + absolutePath);
            }
        } catch (IOException e) {
            System.err.println("Failed to create file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public List<Reservation> getAllReservations() {
        List<Reservation> reservations = new ArrayList<>();
        File file = new File(FILE_PATH);
        String absolutePath = file.getAbsolutePath();
        System.out.println("Reading from file at: " + absolutePath);
        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    reservations.add(Reservation.fromString(line));
                }
            }
        } catch (IOException e) {
            System.err.println("Failed to read from file: " + e.getMessage());
            e.printStackTrace();
        }
        return reservations;
    }

    public void addReservation(Reservation reservation) {
        File file = new File(FILE_PATH);
        String absolutePath = file.getAbsolutePath();
        System.out.println("Attempting to write reservation: " + reservation.toString());
        System.out.println("Writing to file at: " + absolutePath);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            writer.write(reservation.toString());
            writer.newLine();
            System.out.println("Successfully wrote reservation to file: " + absolutePath);
        } catch (IOException e) {
            System.err.println("Failed to write to file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // New method to update a reservation by index
    public void updateReservation(int index, Reservation updatedReservation) {
        List<Reservation> reservations = getAllReservations();
        if (index >= 0 && index < reservations.size()) {
            reservations.set(index, updatedReservation);
            rewriteFile(reservations);
        }
    }

    // New method to delete a reservation by index
    public void deleteReservation(int index) {
        List<Reservation> reservations = getAllReservations();
        if (index >= 0 && index < reservations.size()) {
            reservations.remove(index);
            rewriteFile(reservations);
        }
    }

    // Helper method to rewrite the entire file
    private void rewriteFile(List<Reservation> reservations) {
        File file = new File(FILE_PATH);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, false))) {
            for (Reservation reservation : reservations) {
                writer.write(reservation.toString());
                writer.newLine();
            }
            System.out.println("Successfully rewrote file: " + file.getAbsolutePath());
        } catch (IOException e) {
            System.err.println("Failed to rewrite file: " + e.getMessage());
            e.printStackTrace();
        }
    }
}