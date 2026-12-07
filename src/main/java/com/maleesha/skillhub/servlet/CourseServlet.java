package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.Course;
import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class CourseServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");
        User user = (User) request.getSession().getAttribute("user");

        request.setAttribute("courses", store.getCourses());
        request.setAttribute("enrolments", store.getEnrolments(user.getUsername()));

        request.getRequestDispatcher("/WEB-INF/views/courses.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");
        User user = (User) request.getSession().getAttribute("user");

        try {
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            Course course = store.findCourse(courseId);

            if (course == null) {
                request.setAttribute("error", "Course not found");
            } else if (store.enrol(user.getUsername(), course)) {
                request.setAttribute("message", "You enrolled in " + course.getName());
            } else {
                request.setAttribute("error", "You are already enrolled in this course");
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid course");
        }

        doGet(request, response);
    }
}
