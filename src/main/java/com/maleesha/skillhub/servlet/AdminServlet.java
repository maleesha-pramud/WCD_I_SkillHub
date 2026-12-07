package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.util.Validator;
import com.maleesha.skillhub.model.User;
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
        request.setAttribute("trainers", store.getTrainers());
        // "activeUsers" is already in application scope (updated by SessionListener)

        request.getRequestDispatcher("/WEB-INF/views/admin-dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");
        String action = request.getParameter("action");
        String username = Validator.clean(request.getParameter("username"));
        User student = store.findUser(username);

        if (!"deleteStudent".equals(action)) {
            request.setAttribute("error", "Unknown action");
        } else if (student == null || student.isAdmin()) {
            request.setAttribute("error", "Student not found");
        } else {
            store.deleteStudent(student.getUsername());
            request.setAttribute("message", "Student removed");
        }

        doGet(request, response);
    }
}
