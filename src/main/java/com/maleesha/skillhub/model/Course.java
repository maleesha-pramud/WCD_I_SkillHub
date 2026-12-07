package com.maleesha.skillhub.model;

public class Course {

    private int id;
    private String name;
    private Trainer trainer;
    private String duration;

    public Course(int id, String name, Trainer trainer, String duration) {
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

    public Trainer getTrainer() {
        return trainer;
    }

    public String getDuration() {
        return duration;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setTrainer(Trainer trainer) {
        this.trainer = trainer;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }
}
