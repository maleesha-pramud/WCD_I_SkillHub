package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.Attendance;
import com.maleesha.skillhub.model.Course;
import com.maleesha.skillhub.model.DataStore;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;

public class AttendanceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");

        request.setAttribute("courses", store.getCourses());
        request.setAttribute("today", LocalDate.now().toString()); // default value of the date field

        // the course is chosen first; then only students enrolled in it are listed
        Course selectedCourse = null;
        try {
            selectedCourse = store.findCourse(Integer.parseInt(request.getParameter("courseId")));
        } catch (NumberFormatException e) {
            // no course selected yet
        }
        if (selectedCourse != null) {
            request.setAttribute("selectedCourse", selectedCourse);
            request.setAttribute("students", store.getEnrolledStudents(selectedCourse.getId()));
        }
        request.setAttribute("records", store.getAllAttendance());

        request.getRequestDispatcher("/WEB-INF/views/attendance.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");

        String username = request.getParameter("username");
        String date = request.getParameter("date");
        boolean present = "true".equals(request.getParameter("present"));

        try {
            Course course = store.findCourse(Integer.parseInt(request.getParameter("courseId")));

            if (course == null || store.findUser(username) == null || date == null || date.isEmpty()) {
                request.setAttribute("error", "Please select a student, course and date");
            } else if (!store.isEnrolled(username, course.getId())) {
                request.setAttribute("error", "This student is not enrolled in " + course.getName());
            } else {
                store.addAttendance(new Attendance(username, course, date, present));
                request.setAttribute("message", "Attendance saved");
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid course");
        }

        doGet(request, response);
    }
}
