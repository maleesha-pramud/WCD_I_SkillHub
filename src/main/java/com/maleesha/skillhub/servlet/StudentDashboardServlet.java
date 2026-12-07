package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class StudentDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        DataStore store = (DataStore) getServletContext().getAttribute("store");

        // request scope data for the JSP
        request.setAttribute("enrolments", store.getEnrolments(user.getUsername()));
        request.setAttribute("attendance", store.getAttendance(user.getUsername()));

        request.getRequestDispatcher("/WEB-INF/views/student-dashboard.jsp").forward(request, response);
    }
}
