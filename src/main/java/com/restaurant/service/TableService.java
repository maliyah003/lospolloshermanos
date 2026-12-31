package com.restaurant.service;

import com.restaurant.model.Table;
import com.restaurant.model.Reservation;

import java.io.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

public class TableService {
    private static final String FILE_PATH = ProjectFiles.path("data/tables");
    private static TableService instance;
    private final List<Table> tables;
    private static final DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private TableService() {
        tables = new ArrayList<>();
        File file = new File(FILE_PATH);
        try {
            String absolutePath = file.getAbsolutePath();
            System.out.println("Resolved absolute table file path: " + absolutePath);
            if (!file.exists()) {
                file.getParentFile().mkdirs();
                file.createNewFile();
                System.out.println("Created new table file at: " + absolutePath);
            } else {
                loadTablesFromFile();
            }
        } catch (IOException e) {
            System.err.println("Failed to create or access table file: " + e.getMessage());
            e.printStackTrace();
        }
    }
    public static synchronized TableService getInstance() {
        if (instance == null) {
            instance = new TableService();
        }
        return instance;
    }

    private void loadTablesFromFile() {
        tables.clear();
        try (BufferedReader reader = new BufferedReader(new FileReader(FILE_PATH))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    Table table = Table.fromString(line);
                    if (table != null) {
                        tables.add(table);
                    }
                }
            }
        } catch (IOException e) {
            System.err.println("Failed to read from table file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void saveTablesToFile() {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (Table table : tables) {
                writer.write(table.toString());
                writer.newLine();
            }
        } catch (IOException e) {
            System.err.println("Failed to write to table file: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // Frees tables whose booking has ended. Runs on every read, so it also works after a restart.
    private synchronized void releaseEndedReservations() {
        LocalDateTime now = LocalDateTime.now();
        boolean changed = false;
        for (Table table : tables) {
            Reservation reservation = table.getReservation();
            if (reservation == null) {
                continue;
            }
            LocalDateTime end = LocalDateTime.parse(
                    reservation.getDate() + " " + reservation.getTime(), DATE_TIME_FORMATTER).plusHours(2);
            if (!end.isAfter(now)) {
                table.setReservation(null);
                table.setStatus("Available");
                changed = true;
                System.out.println("Table " + table.getTableNumber() + " is now available again");
            }
        }
        if (changed) {
            saveTablesToFile();
        }
    }

    public List<Table> getAllTables() {
        releaseEndedReservations();
        return new ArrayList<>(tables);
    }

    public List<Table> getAvailableTablesForPartySize(int partySize) {
        releaseEndedReservations();
        List<Table> availableTables = new ArrayList<>();
        for (Table table : tables) {
            if ("Available".equals(table.getStatus()) && table.getCapacity() >= partySize) {
                availableTables.add(table);
            }
        }
        return availableTables;
    }

    public List<Table> getAvailableTablesForPartySizeAndTime(int partySize, LocalDateTime dateTime) {
        releaseEndedReservations();
        List<Table> suitableTables = new ArrayList<>();
        for (Table table : tables) {
            if ("Available".equals(table.getStatus()) && table.getCapacity() >= partySize) {
                suitableTables.add(table);
            } else if ("Reserved".equals(table.getStatus()) && table.getReservation() != null) {
                LocalDateTime reservationStart = LocalDateTime.parse(
                        table.getReservation().getDate() + " " + table.getReservation().getTime(),
                        DATE_TIME_FORMATTER
                );
                LocalDateTime reservationEnd = reservationStart.plusHours(2);
                if (reservationEnd.isBefore(dateTime) && table.getCapacity() >= partySize) {
                    suitableTables.add(table);
                }
            }
        }
        return suitableTables;
    }

    public Table getTableByNumber(int tableNumber) {
        releaseEndedReservations();
        for (Table table : tables) {
            if (table.getTableNumber() == tableNumber) {
                return table;
            }
        }
        return null;
    }

    public boolean addTable(Table table) {
        if (getTableByNumber(table.getTableNumber()) != null) {
            return false;
        }
        tables.add(table);
        saveTablesToFile();
        return true;
    }

    public boolean updateTable(Table updatedTable) {
        for (int i = 0; i < tables.size(); i++) {
            if (tables.get(i).getTableNumber() == updatedTable.getTableNumber()) {
                tables.set(i, updatedTable);
                saveTablesToFile();
                return true;
            }
        }
        return false;
    }

    public boolean deleteTable(int tableNumber) {
        for (int i = 0; i < tables.size(); i++) {
            if (tables.get(i).getTableNumber() == tableNumber) {
                tables.remove(i);
                saveTablesToFile();
                return true;
            }
        }
        return false;
    }

    // Frees the table held by a cancelled booking
    public synchronized void cancelReservation(Reservation reservation) {
        Table table = getTableByReservation(reservation);
        if (table != null) {
            table.setReservation(null);
            table.setStatus("Available");
            saveTablesToFile();
        }
    }

    // Keeps the table's copy of a booking in step when the booking is edited
    public synchronized void updateReservation(Reservation current, Reservation updated) {
        Table table = getTableByReservation(current);
        if (table != null) {
            table.setReservation(updated);
            saveTablesToFile();
        }
    }

    private Table getTableByReservation(Reservation reservation) {
        for (Table table : tables) {
            // Compared by content: after a restart the two files load as separate objects
            if (table.getReservation() != null && table.getReservation().toString().equals(reservation.toString())) {
                return table;
            }
        }
        return null;
    }

    public synchronized boolean reserveTable(int tableNumber, Reservation reservation) {
        Table table = getTableByNumber(tableNumber);
        if (table == null) {
            return false;
        }

        // Parse the reservation date and time
        String dateTimeStr = reservation.getDate() + " " + reservation.getTime();
        LocalDateTime reservationStart = LocalDateTime.parse(dateTimeStr, DATE_TIME_FORMATTER);
        LocalDateTime reservationEnd = reservationStart.plusHours(2);

        // Check if the table is available for the requested time
        if ("Reserved".equals(table.getStatus()) && table.getReservation() != null) {
            String existingDateTimeStr = table.getReservation().getDate() + " " + table.getReservation().getTime();
            LocalDateTime existingStart = LocalDateTime.parse(existingDateTimeStr, DATE_TIME_FORMATTER);
            LocalDateTime existingEnd = existingStart.plusHours(2);

            // If the new reservation overlaps with the existing one, reject it
            if (!(reservationEnd.isBefore(existingStart) || reservationStart.isAfter(existingEnd))) {
                return false;
            }
        }

        // Reserve the table
        table.setStatus("Reserved");
        table.setReservation(reservation);
        updateTable(table);

        return true;
    }
}