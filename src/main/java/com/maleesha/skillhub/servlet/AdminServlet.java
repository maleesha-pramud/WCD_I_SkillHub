package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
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

        if ("deleteStudent".equals(action)) {
            store.deleteStudent(request.getParameter("username"));
            request.setAttribute("message", "Student removed");
        }

        doGet(request, response);
    }
}
