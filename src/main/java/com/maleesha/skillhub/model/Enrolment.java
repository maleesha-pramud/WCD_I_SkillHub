package com.maleesha.skillhub.model;

public class Enrolment {

    private String username;
    private Course course;

    public Enrolment(String username, Course course) {
        this.username = username;
        this.course = course;
    }

    public String getUsername() {
        return username;
    }

    public Course getCourse() {
        return course;
    }
}
