package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.Trainer;
import com.maleesha.skillhub.util.Validator;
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
            request.setAttribute("editTrainer", store.findTrainer(Validator.toId(edit)));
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
        int id = Validator.toId(request.getParameter("id"));

        if (!"add".equals(action) && !"update".equals(action) && !"delete".equals(action)) {
            request.setAttribute("error", "Unknown action");
            doGet(request, response);
            return;
        }

        // update and delete need an existing trainer
        if (!"add".equals(action) && store.findTrainer(id) == null) {
            request.setAttribute("error", "Trainer not found");
            doGet(request, response);
            return;
        }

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
        String name = Validator.clean(request.getParameter("name"));
        String email = Validator.clean(request.getParameter("email")).toLowerCase();
        String specialisation = Validator.clean(request.getParameter("specialisation"));
        Trainer sameEmail = store.findTrainerByEmail(email);

        String error = null;
        if (name.isEmpty() || email.isEmpty() || specialisation.isEmpty()) {
            error = "Please fill all trainer details";
        } else if (!Validator.isPersonName(name)) {
            error = "Name can only contain letters, spaces, dots, apostrophes and dashes (2-60 characters)";
        } else if (!Validator.isEmail(email)) {
            error = "Please enter a valid email address";
        } else if (!Validator.isTitle(specialisation)) {
            error = "Specialisation must be 2-60 characters (letters, numbers and . , & / ( ) + # ' -)";
        } else if (sameEmail != null && sameEmail.getId() != id) {
            error = "Another trainer already uses this email";
        }

        if (error != null) {
            request.setAttribute("error", error);
            if ("update".equals(action)) {
                request.setAttribute("editTrainer", store.findTrainer(id)); // stay in edit mode
            }
        } else if ("update".equals(action)) {
            store.updateTrainer(id, name, email, specialisation);
            request.setAttribute("message", "Trainer updated");
        } else {
            store.addTrainer(name, email, specialisation);
            request.setAttribute("message", "Trainer added successfully");
        }

        doGet(request, response);
    }
}
