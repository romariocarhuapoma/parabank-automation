package com.parabank.utils;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Random;

public class TestDataGenerator {
    private static final Random random = new Random();

    public static String generateUniqueUsername() {
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return "user" + timestamp;
    }

    public static String generateUniqueEmail() {
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return "test" + timestamp + "@parabank.com";
    }

    public static String generatePassword() {
        return "Test@123";
    }

    public static String generateFirstName() {
        String[] names = {"John", "Jane", "Michael", "Sarah", "David", "Emma", "Robert", "Lisa"};
        return names[random.nextInt(names.length)];
    }

    public static String generateLastName() {
        String[] names = {"Smith", "Johnson", "Williams", "Brown", "Jones", "Garcia", "Miller", "Davis"};
        return names[random.nextInt(names.length)];
    }

    public static String generateAddress() {
        return (100 + random.nextInt(900)) + " Main Street";
    }

    public static String generateCity() {
        String[] cities = {"New York", "Los Angeles", "Chicago", "Houston", "Phoenix", "Philadelphia"};
        return cities[random.nextInt(cities.length)];
    }

    public static String generateState() {
        String[] states = {"NY", "CA", "IL", "TX", "AZ", "PA"};
        return states[random.nextInt(states.length)];
    }

    public static String generateZipCode() {
        return String.format("%05d", random.nextInt(100000));
    }

    public static String generatePhoneNumber() {
        return String.format("%03d-%03d-%04d", 
            random.nextInt(1000), 
            random.nextInt(1000), 
            random.nextInt(10000));
    }

    public static String generateSSN() {
        return String.format("%03d-%02d-%04d", 
            random.nextInt(1000), 
            random.nextInt(100), 
            random.nextInt(10000));
    }
}
