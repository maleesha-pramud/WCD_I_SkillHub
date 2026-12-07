package com.maleesha.skillhub.model;

import java.util.ArrayList;
import java.util.List;

/**
 * Keeps all application data in memory (no database).
 * One object of this class is stored in the ServletContext (application scope).
 */
public class DataStore {

    private final List<User> users = new ArrayList<>();
    private final List<Trainer> trainers = new ArrayList<>();
    private final List<Course> courses = new ArrayList<>();
    private final List<Enrolment> enrolments = new ArrayList<>();
    private final List<Attendance> attendanceList = new ArrayList<>();
    private int nextTrainerId = 1;
    private int nextCourseId = 1;

    // ---------- users ----------

    public synchronized void addUser(User user) {
        users.add(user);
    }

    public synchronized User findUser(String username) {
        for (User u : users) {
            if (u.getUsername().equalsIgnoreCase(username)) {
                return u;
            }
        }
        return null;
    }

    public synchronized User login(String username, String password) {
        User u = findUser(username);
        if (u != null && u.getPassword().equals(password)) {
            return u;
        }
        return null;
    }

    public synchronized List<User> getStudents() {
        List<User> list = new ArrayList<>();
        for (User u : users) {
            if (!u.isAdmin()) {
                list.add(u);
            }
        }
        return list;
    }

    public synchronized void deleteStudent(String username) {
        users.removeIf(u -> u.getUsername().equals(username) && !u.isAdmin());
        enrolments.removeIf(e -> e.getUsername().equals(username));
        attendanceList.removeIf(a -> a.getUsername().equals(username));
    }

    // ---------- trainers ----------

    public synchronized void addTrainer(String name, String email, String specialisation) {
        trainers.add(new Trainer(nextTrainerId++, name, email, specialisation));
    }

    public synchronized Trainer findTrainer(int id) {
        for (Trainer t : trainers) {
            if (t.getId() == id) {
                return t;
            }
        }
        return null;
    }

    public synchronized List<Trainer> getTrainers() {
        return new ArrayList<>(trainers);
    }

    // ---------- courses ----------

    public synchronized void addCourse(String name, Trainer trainer, String duration) {
        courses.add(new Course(nextCourseId++, name, trainer, duration));
    }

    public synchronized Course findCourse(int id) {
        for (Course c : courses) {
            if (c.getId() == id) {
                return c;
            }
        }
        return null;
    }

    public synchronized List<Course> getCourses() {
        return new ArrayList<>(courses);
    }

    // ---------- enrolments ----------

    public synchronized boolean enrol(String username, Course course) {
        for (Enrolment e : enrolments) {
            if (e.getUsername().equals(username) && e.getCourse().getId() == course.getId()) {
                return false; // already enrolled
            }
        }
        enrolments.add(new Enrolment(username, course));
        return true;
    }

    public synchronized List<Enrolment> getEnrolments(String username) {
        List<Enrolment> list = new ArrayList<>();
        for (Enrolment e : enrolments) {
            if (e.getUsername().equals(username)) {
                list.add(e);
            }
        }
        return list;
    }

    public synchronized boolean isEnrolled(String username, int courseId) {
        for (Enrolment e : enrolments) {
            if (e.getUsername().equals(username) && e.getCourse().getId() == courseId) {
                return true;
            }
        }
        return false;
    }

    // ---------- attendance ----------

    public synchronized void addAttendance(Attendance attendance) {
        attendanceList.add(attendance);
    }

    public synchronized List<Attendance> getAttendance(String username) {
        List<Attendance> list = new ArrayList<>();
        for (Attendance a : attendanceList) {
            if (a.getUsername().equals(username)) {
                list.add(a);
            }
        }
        return list;
    }

    public synchronized List<Attendance> getAllAttendance() {
        return new ArrayList<>(attendanceList);
    }
}
