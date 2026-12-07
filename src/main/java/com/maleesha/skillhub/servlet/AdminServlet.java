package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.Trainer;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");

        request.setAttribute("students", store.getStudents());
        request.setAttribute("courses", store.getCourses());
        request.setAttribute("trainers", store.getTrainers()); // for the trainer drop-down
        // "activeUsers" is already in application scope (updated by SessionListener)

        request.getRequestDispatcher("/WEB-INF/views/admin-dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");
        String action = request.getParameter("action");

        if ("addCourse".equals(action)) {
            String name = request.getParameter("name");
            String trainerId = request.getParameter("trainerId");
            String duration = request.getParameter("duration");
            Trainer trainer = isEmpty(trainerId) ? null : store.findTrainer(Integer.parseInt(trainerId));

            if (isEmpty(name) || trainer == null || isEmpty(duration)) {
                request.setAttribute("error", "Please fill all course details");
            } else {
                store.addCourse(name.trim(), trainer, duration.trim());
                request.setAttribute("message", "Course added successfully");
            }
        } else if ("deleteStudent".equals(action)) {
            store.deleteStudent(request.getParameter("username"));
            request.setAttribute("message", "Student removed");
        }

        doGet(request, response);
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}
