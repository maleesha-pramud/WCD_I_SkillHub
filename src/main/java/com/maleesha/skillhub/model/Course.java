package com.maleesha.skillhub.model;

public class Course {

    private int id;
    private String name;
    private String trainer;
    private String duration;

    public Course(int id, String name, String trainer, String duration) {
        this.id = id;
        this.name = name;
        this.trainer = trainer;
        this.duration = duration;
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getTrainer() {
        return trainer;
    }

    public String getDuration() {
        return duration;
    }
}
