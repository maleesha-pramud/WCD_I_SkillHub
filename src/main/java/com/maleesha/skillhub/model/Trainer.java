package com.maleesha.skillhub.model;

public class Trainer {

    private int id;
    private String name;
    private String email;
    private String specialisation;

    public Trainer(int id, String name, String email, String specialisation) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.specialisation = specialisation;
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getEmail() {
        return email;
    }

    public String getSpecialisation() {
        return specialisation;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setSpecialisation(String specialisation) {
        this.specialisation = specialisation;
    }
}
