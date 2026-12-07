package com.maleesha.skillhub.model;

public class Attendance {

    private String username;
    private Course course;
    private String date;
    private boolean present;

    public Attendance(String username, Course course, String date, boolean present) {
        this.username = username;
        this.course = course;
        this.date = date;
        this.present = present;
    }

    public String getUsername() {
        return username;
    }

    public Course getCourse() {
        return course;
    }

    public String getDate() {
        return date;
    }

    public boolean isPresent() {
        return present;
    }
}
