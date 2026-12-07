package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Admin page to manage trainers (CRUD).
 * GET  /admin/trainers            -> list trainers
 * GET  /admin/trainers?edit=2     -> list + fill the form with trainer 2
 * POST action=add | update | delete
 */
public class TrainerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");

        String edit = request.getParameter("edit");
        if (edit != null && request.getAttribute("editTrainer") == null) {
            request.setAttribute("editTrainer", store.findTrainer(toInt(edit)));
        }

        request.setAttribute("trainers", store.getTrainers());
        request.setAttribute("courses", store.getCourses()); // to show which courses each trainer teaches

        request.getRequestDispatcher("/WEB-INF/views/trainers.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DataStore store = (DataStore) getServletContext().getAttribute("store");
        String action = request.getParameter("action");
        int id = toInt(request.getParameter("id"));

        if ("delete".equals(action)) {
            if (store.deleteTrainer(id)) {
                request.setAttribute("message", "Trainer deleted");
            } else {
                request.setAttribute("error", "This trainer still teaches a course. Change the course trainer first.");
            }
            doGet(request, response);
            return;
        }

        // add or update
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String specialisation = request.getParameter("specialisation");

        if (isEmpty(name) || isEmpty(email) || isEmpty(specialisation)) {
            request.setAttribute("error", "Please fill all trainer details");
            keepEditing(request, store, action, id);
        } else if (!email.contains("@")) {
            request.setAttribute("error", "Please enter a valid email address");
            keepEditing(request, store, action, id);
        } else if ("update".equals(action)) {
            store.updateTrainer(id, name.trim(), email.trim(), specialisation.trim());
            request.setAttribute("message", "Trainer updated");
        } else {
            store.addTrainer(name.trim(), email.trim(), specialisation.trim());
            request.setAttribute("message", "Trainer added successfully");
        }

        doGet(request, response);
    }

    /** If an update fails validation, keep the form in edit mode. */
    private void keepEditing(HttpServletRequest request, DataStore store, String action, int id) {
        if ("update".equals(action)) {
            request.setAttribute("editTrainer", store.findTrainer(id));
        }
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
