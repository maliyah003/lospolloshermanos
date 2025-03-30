package com.restaurant.service;

import com.restaurant.model.Reservation;

import java.io.*;

public class ReservationService {
    private static final String FILE_PATH = "/Users/mac/Documents/Y1S2/OOP/RestaurantTableReservationPlatform/data/reservations.txt";
    private final ArrayQueue reservationQueue;

    public ReservationService() {
        reservationQueue = new ArrayQueue(100); // Set a reasonable capacity (e.g., 100 reservations)
        File file = new File(FILE_PATH);
        try {
            String absolutePath = file.getAbsolutePath();
            System.out.println("Resolved absolute file path: " + absolutePath);
            if (!file.exists()) {
                file.getParentFile().mkdirs();
                file.createNewFile();
                System.out.println("Created new file at: " + absolutePath);
            } else {
                System.out.println("File already exists at: " + absolutePath);
                loadReservationsFromFile(); // Load existing reservations into queue
            }
        } catch (IOException e) {
            System.err.println("Failed to create or access file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // Custom array-based queue implementation
    private class ArrayQueue {
        private Reservation[] queue;
        private int front; // Index of the front element
        private int rear;  // Index where the next element will be added
        private int size;  // Current number of elements
        private int capacity; // Maximum capacity

        public ArrayQueue(int capacity) {
            this.capacity = capacity;
            this.queue = new Reservation[capacity];
            this.front = 0;
            this.rear = 0;
            this.size = 0;
        }

        public void offer(Reservation reservation) {
            if (size == capacity) {
                throw new IllegalStateException("Queue is full");
            }
            queue[rear] = reservation;
            rear = (rear + 1) % capacity; // Circular increment
            size++;
            System.out.println("Enqueued: " + reservation);
        }

        public Reservation poll() {
            if (isEmpty()) {
                return null;
            }
            Reservation reservation = queue[front];
            queue[front] = null; // Clear reference
            front = (front + 1) % capacity; // Circular increment
            size--;
            System.out.println("Dequeued: " + reservation);
            return reservation;
        }

        public Reservation peek() {
            if (isEmpty()) {
                return null;
            }
            return queue[front];
        }

        public boolean isEmpty() {
            return size == 0;
        }

        public int size() {
            return size;
        }

        // Get all reservations as an array (for display purposes)
        public Reservation[] toArray() {
            Reservation[] result = new Reservation[size];
            for (int i = 0; i < size; i++) {
                result[i] = queue[(front + i) % capacity];
            }
            return result;
        }

        // Update an element by index (for edit feature)
        public void update(int index, Reservation updatedReservation) {
            if (index < 0 || index >= size) {
                throw new IndexOutOfBoundsException("Invalid index: " + index);
            }
            queue[(front + index) % capacity] = updatedReservation;
        }

        // Delete an element by index (shifts elements)
        public void remove(int index) {
            if (index < 0 || index >= size) {
                throw new IndexOutOfBoundsException("Invalid index: " + index);
            }
            for (int i = index; i < size - 1; i++) {
                queue[(front + i) % capacity] = queue[(front + i + 1) % capacity];
            }
            queue[(front + size - 1) % capacity] = null;
            rear = (rear - 1 + capacity) % capacity;
            size--;
        }
    }

    // Load reservations from file into queue
    private void loadReservationsFromFile() {
        try (BufferedReader reader = new BufferedReader(new FileReader(FILE_PATH))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    reservationQueue.offer(Reservation.fromString(line));
                }
            }
            System.out.println("Loaded reservations into queue");
        } catch (IOException e) {
            System.err.println("Failed to read from file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // Get all reservations (returns a copy as an array)
    public Reservation[] getAllReservations() {
        return reservationQueue.toArray();
    }

    // Add a reservation to the queue
    public void addReservation(Reservation reservation) {
        reservationQueue.offer(reservation);
        appendToFile(reservation); // Persist to file
    }

    // Helper method to append a single reservation to file
    private void appendToFile(Reservation reservation) {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, true))) {
            writer.write(reservation.toString());
            writer.newLine();
            System.out.println("Appended reservation to file: " + reservation);
        } catch (IOException e) {
            System.err.println("Failed to append to file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // Update a reservation by index
    public void updateReservation(int index, Reservation updatedReservation) {
        reservationQueue.update(index, updatedReservation);
        rewriteFile(); // Update file
    }

    // Delete a reservation by index
    public void deleteReservation(int index) {
        reservationQueue.remove(index);
        rewriteFile(); // Update file
    }

    // Rewrite the entire file with current queue contents
    private void rewriteFile() {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            Reservation[] reservations = reservationQueue.toArray();
            for (Reservation reservation : reservations) {
                writer.write(reservation.toString());
                writer.newLine();
            }
            System.out.println("Rewrote file with queue contents");
        } catch (IOException e) {
            System.err.println("Failed to rewrite file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // Dequeue the next reservation
    public Reservation dequeueReservation() {
        Reservation reservation = reservationQueue.poll();
        if (reservation != null) {
            rewriteFile(); // Update file after dequeuing
        }
        return reservation;
    }

    // Peek at the next reservation without removing it
    public Reservation peekReservation() {
        return reservationQueue.peek();
    }

    // Check if queue is empty
    public boolean isEmpty() {
        return reservationQueue.isEmpty();
    }

    // Get queue size
    public int size() {
        return reservationQueue.size();
    }
}