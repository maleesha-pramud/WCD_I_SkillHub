package com.maleesha.skillhub.listener;

import com.maleesha.skillhub.model.Attendance;
import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.User;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;

/**
 * Runs once when the application is deployed / started.
 * Creates the in-memory DataStore with some sample data and keeps it in application scope.
 */
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext context = sce.getServletContext();

        DataStore store = new DataStore();

        // sample users
        store.addUser(new User("admin", "admin@skillhub.lk", "admin123", "System Administrator", "ADMIN"));
        store.addUser(new User("student1", "kamal@gmail.com", "1234", "Kamal Perera", "STUDENT"));
        store.addUser(new User("student2", "nimali@gmail.com", "1234", "Nimali Silva", "STUDENT"));

        // sample trainers
        store.addTrainer("Mr. Saman Kumara", "saman@skillhub.lk", "Software Development");
        store.addTrainer("Ms. Dilini Fernando", "dilini@skillhub.lk", "UI / UX Design");
        store.addTrainer("Mr. Ruwan Jayasinghe", "ruwan@skillhub.lk", "Business & Soft Skills");

        // sample courses (each course has a trainer)
        store.addCourse("Java Programming", store.findTrainer(1), "3 Months");
        store.addCourse("Web Design", store.findTrainer(2), "2 Months");
        store.addCourse("Business Communication", store.findTrainer(3), "1 Month");

        // sample enrolment + attendance
        store.enrol("student1", store.findCourse(1));
        store.addAttendance(new Attendance("student1", store.findCourse(1), "2026-12-01", true));

        context.setAttribute("store", store);
        context.setAttribute("activeUsers", 0);

        // read a context-param from web.xml
        String academyName = context.getInitParameter("academyName");
        context.setAttribute("academyName", academyName);

        System.out.println("SkillHub started: " + academyName);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("SkillHub stopped. In-memory data is cleared.");
    }
}
