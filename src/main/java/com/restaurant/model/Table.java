package com.restaurant.model;

public class Table {
    private int tableNumber;
    private int capacity;
    private String status;
    private String location;
    private Reservation reservation; // To track the reservation associated with this table

    public Table(int tableNumber, int capacity, String status, String location) {
        this.tableNumber = tableNumber;
        this.capacity = capacity;
        this.status = status != null ? status : "Available";
        this.location = location != null ? location : "Indoor";
        this.reservation = null;
    }

    // Getters and Setters
    public int getTableNumber() {
        return tableNumber;
    }

    public void setTableNumber(int tableNumber) {
        this.tableNumber = tableNumber;
    }

    public int getCapacity() {
        return capacity;
    }

    public void setCapacity(int capacity) {
        this.capacity = capacity;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public Reservation getReservation() {
        return reservation;
    }

    public void setReservation(Reservation reservation) {
        this.reservation = reservation;
    }

    @Override
    public String toString() {
        String line = tableNumber + "," + capacity + "," + status + "," + location;
        if (reservation != null) {
            // The name goes last because it may itself contain commas
            line += "," + reservation.getDate() + "," + reservation.getTime() + "," + reservation.getPartySize()
                    + "," + (reservation.getUsername() != null ? reservation.getUsername() : "")
                    + "," + reservation.getName();
        }
        return line;
    }

    public static Table fromString(String line) {
        try {
            String[] parts = line.split(",", 9);
            if (parts.length < 4) {
                System.err.println("Invalid table data format: " + line);
                return null;
            }
            int tableNumber = Integer.parseInt(parts[0]);
            int capacity = Integer.parseInt(parts[1]);
            String status = parts[2];
            String location = parts[3];
            Table table = new Table(tableNumber, capacity, status, location);
            if (parts.length == 9) {
                String username = parts[7].isEmpty() ? null : parts[7];
                table.setReservation(new Reservation(parts[8], parts[4], parts[5], Integer.parseInt(parts[6]), username));
            }
            return table;
        } catch (NumberFormatException e) {
            System.err.println("Error parsing table data: " + line + ", " + e.getMessage());
            return null;
        }
    }
}