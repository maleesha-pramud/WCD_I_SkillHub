package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.Attendance;
import com.maleesha.skillhub.model.Course;
import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.util.Validator;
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
        request.setAttribute("today", LocalDate.now().toString()); // default value + latest allowed date
        request.setAttribute("minDate", LocalDate.now().minusYears(1).toString());

        // the course is chosen first; then only students enrolled in it are listed
        Course selectedCourse = store.findCourse(Validator.toId(request.getParameter("courseId")));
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

        Course course = store.findCourse(Validator.toId(request.getParameter("courseId")));
        String username = Validator.clean(request.getParameter("username"));
        LocalDate date = Validator.toDate(request.getParameter("date"));
        String status = request.getParameter("present");

        if (course == null) {
            request.setAttribute("error", "Please select a valid course");
        } else if (store.findUser(username) == null) {
            request.setAttribute("error", "Please select a valid student");
        } else if (date == null) {
            request.setAttribute("error", "Please enter a valid date");
        } else if (date.isAfter(LocalDate.now())) {
            request.setAttribute("error", "Attendance cannot be marked for a future date");
        } else if (date.isBefore(LocalDate.now().minusYears(1))) {
            request.setAttribute("error", "The date is more than one year ago");
        } else if (!"true".equals(status) && !"false".equals(status)) {
            request.setAttribute("error", "Please choose Present or Absent");
        } else if (!store.isEnrolled(username, course.getId())) {
            request.setAttribute("error", "This student is not enrolled in " + course.getName());
        } else if (store.hasAttendance(username, course.getId(), date.toString())) {
            request.setAttribute("error", "Attendance is already recorded for this student on " + date);
        } else {
            // date.toString() is always yyyy-MM-dd, so only a safe value is stored
            store.addAttendance(new Attendance(username, course, date.toString(), "true".equals(status)));
            request.setAttribute("message", "Attendance saved");
        }

        doGet(request, response);
    }
}
