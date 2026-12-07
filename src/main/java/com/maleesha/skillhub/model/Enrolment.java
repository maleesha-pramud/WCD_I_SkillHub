package com.maleesha.skillhub.model;

public class Enrolment {

    private String email;
    private Course course;

    public Enrolment(String email, Course course) {
        this.email = email;
        this.course = course;
    }

    public String getEmail() {
        return email;
    }

    public Course getCourse() {
        return course;
    }
}
