package com.restaurant.model;

public class Reservation {
    private String name;
    private String date;
    private String time;
    private int partySize;

    public Reservation() {}

    public Reservation(String name, String date, String time, int partySize) {
        this.name = name;
        this.date = date;
        this.time = time;
        this.partySize = partySize;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

    public String getTime() {
        return time;
    }

    public void setTime(String time) {
        this.time = time;
    }

    public int getPartySize() {
        return partySize;
    }

    public void setPartySize(int partySize) {
        this.partySize = partySize;
    }

    @Override
    public String toString() {
        return name + "," + date + "," + time + "," + partySize;
    }

    public static Reservation fromString(String line) {
        String[] parts = line.split(",");
        return new Reservation(parts[0], parts[1], parts[2], Integer.parseInt(parts[3]));
    }
}