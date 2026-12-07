package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.Course;
import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.Trainer;
import com.maleesha.skillhub.util.Validator;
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
            request.setAttribute("editCourse", store.findCourse(Validator.toId(edit)));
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
        int id = Validator.toId(request.getParameter("id"));

        if (!"add".equals(action) && !"update".equals(action) && !"delete".equals(action)) {
            request.setAttribute("error", "Unknown action");
            doGet(request, response);
            return;
        }

        // update and delete need an existing course
        if (!"add".equals(action) && store.findCourse(id) == null) {
            request.setAttribute("error", "Course not found");
            doGet(request, response);
            return;
        }

        if ("delete".equals(action)) {
            store.deleteCourse(id);
            request.setAttribute("message", "Course deleted (with its enrolments and attendance)");
            doGet(request, response);
            return;
        }

        // add or update
        String name = Validator.clean(request.getParameter("name"));
        String duration = Validator.clean(request.getParameter("duration"));
        Trainer trainer = store.findTrainer(Validator.toId(request.getParameter("trainerId")));
        Course sameName = store.findCourseByName(name);

        String error = null;
        if (name.isEmpty() || duration.isEmpty()) {
            error = "Please fill all course details";
        } else if (!Validator.isTitle(name)) {
            error = "Course name must be 2-60 characters (letters, numbers and . , & / ( ) + # ' -)";
        } else if (trainer == null) {
            error = "Please select a valid trainer";
        } else if (!Validator.isDuration(duration)) {
            error = "Duration must look like \"3 Months\", \"6 Weeks\" or \"10 Days\"";
        } else if (sameName != null && sameName.getId() != id) {
            error = "A course with this name already exists";
        }

        if (error != null) {
            request.setAttribute("error", error);
            if ("update".equals(action)) {
                request.setAttribute("editCourse", store.findCourse(id)); // stay in edit mode
            }
        } else if ("update".equals(action)) {
            store.updateCourse(id, name, trainer, duration);
            request.setAttribute("message", "Course updated");
        } else {
            store.addCourse(name, trainer, duration);
            request.setAttribute("message", "Course added successfully");
        }

        doGet(request, response);
    }
}
