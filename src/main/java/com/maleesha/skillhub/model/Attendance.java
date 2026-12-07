package com.maleesha.skillhub.model;

public class Attendance {

    private String email;
    private Course course;
    private String date;
    private boolean present;

    public Attendance(String email, Course course, String date, boolean present) {
        this.email = email;
        this.course = course;
        this.date = date;
        this.present = present;
    }

    public String getEmail() {
        return email;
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
