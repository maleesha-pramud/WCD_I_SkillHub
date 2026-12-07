package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.Trainer;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Admin page to manage courses (CRUD).
 * GET  /admin/courses            -> list courses
 * GET  /admin/courses?edit=2     -> list + fill the form with course 2
 * POST action=add | update | delete
 */
public class ManageCourseServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");

        String edit = request.getParameter("edit");
        if (edit != null && request.getAttribute("editCourse") == null) {
            request.setAttribute("editCourse", store.findCourse(toInt(edit)));
        }

        request.setAttribute("courses", store.getCourses());
        request.setAttribute("trainers", store.getTrainers()); // for the trainer drop-down

        request.getRequestDispatcher("/WEB-INF/views/manage-courses.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");
        String action = request.getParameter("action");
        int id = toInt(request.getParameter("id"));

        if ("delete".equals(action)) {
            store.deleteCourse(id);
            request.setAttribute("message", "Course deleted (with its enrolments and attendance)");
            doGet(request, response);
            return;
        }

        // add or update
        String name = request.getParameter("name");
        String duration = request.getParameter("duration");
        Trainer trainer = store.findTrainer(toInt(request.getParameter("trainerId")));

        if (isEmpty(name) || trainer == null || isEmpty(duration)) {
            request.setAttribute("error", "Please fill all course details");
            if ("update".equals(action)) {
                request.setAttribute("editCourse", store.findCourse(id)); // stay in edit mode
            }
        } else if ("update".equals(action)) {
            store.updateCourse(id, name.trim(), trainer, duration.trim());
            request.setAttribute("message", "Course updated");
        } else {
            store.addCourse(name.trim(), trainer, duration.trim());
            request.setAttribute("message", "Course added successfully");
        }

        doGet(request, response);
    }

    private int toInt(String value) {
        try {
            return Integer.parseInt(value);
        } catch (NumberFormatException e) {
            return -1;
        }
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}
