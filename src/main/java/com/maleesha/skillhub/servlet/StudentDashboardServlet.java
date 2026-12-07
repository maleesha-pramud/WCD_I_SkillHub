package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.Attendance;
import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

public class StudentDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        DataStore store = (DataStore) getServletContext().getAttribute("store");

        List<Attendance> attendance = store.getAttendance(user.getUsername());

        // attendance rate = present classes / all recorded classes
        int present = 0;
        for (Attendance a : attendance) {
            if (a.isPresent()) {
                present++;
            }
        }
        int rate = attendance.isEmpty() ? 0 : present * 100 / attendance.size();

        // request scope data for the JSP
        request.setAttribute("enrolments", store.getEnrolments(user.getUsername()));
        request.setAttribute("attendance", attendance);
        request.setAttribute("attendanceRate", rate);

        request.getRequestDispatcher("/WEB-INF/views/student-dashboard.jsp").forward(request, response);
    }
}
