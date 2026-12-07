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

    public synchronized User findUserByEmail(String email) {
        for (User u : users) {
            if (u.getEmail().equalsIgnoreCase(email)) {
                return u;
            }
        }
        return null;
    }

    public synchronized Trainer findTrainerByEmail(String email) {
        for (Trainer t : trainers) {
            if (t.getEmail().equalsIgnoreCase(email)) {
                return t;
            }
        }
        return null;
    }

    public synchronized Course findCourseByName(String name) {
        for (Course c : courses) {
            if (c.getName().equalsIgnoreCase(name)) {
                return c;
            }
        }
        return null;
    }

    /** The user can sign in with either the username or the email address. */
    public synchronized User login(String usernameOrEmail, String password) {
        if (usernameOrEmail == null) {
            return null;
        }
        String value = usernameOrEmail.trim();
        User u = value.contains("@") ? findUserByEmail(value) : findUser(value);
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

    public synchronized void updateTrainer(int id, String name, String email, String specialisation) {
        Trainer t = findTrainer(id);
        if (t != null) {
            t.setName(name);
            t.setEmail(email);
            t.setSpecialisation(specialisation);
        }
    }

    /** Returns false if the trainer still teaches a course (it must be re-assigned first). */
    public synchronized boolean deleteTrainer(int id) {
        for (Course c : courses) {
            if (c.getTrainer().getId() == id) {
                return false;
            }
        }
        return trainers.removeIf(t -> t.getId() == id);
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

    // Enrolments keep a reference to the same Course object, so they see the changes too
    public synchronized void updateCourse(int id, String name, Trainer trainer, String duration) {
        Course c = findCourse(id);
        if (c != null) {
            c.setName(name);
            c.setTrainer(trainer);
            c.setDuration(duration);
        }
    }

    /** Deletes the course together with its enrolments and attendance records. */
    public synchronized void deleteCourse(int id) {
        courses.removeIf(c -> c.getId() == id);
        enrolments.removeIf(e -> e.getCourse().getId() == id);
        attendanceList.removeIf(a -> a.getCourse().getId() == id);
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

    /** Students who are enrolled in the given course. */
    public synchronized List<User> getEnrolledStudents(int courseId) {
        List<User> list = new ArrayList<>();
        for (Enrolment e : enrolments) {
            if (e.getCourse().getId() == courseId) {
                User u = findUser(e.getUsername());
                if (u != null) {
                    list.add(u);
                }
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

    /** True if attendance is already recorded for this student, course and date. */
    public synchronized boolean hasAttendance(String username, int courseId, String date) {
        for (Attendance a : attendanceList) {
            if (a.getUsername().equals(username) && a.getCourse().getId() == courseId
                    && a.getDate().equals(date)) {
                return true;
            }
        }
        return false;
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
