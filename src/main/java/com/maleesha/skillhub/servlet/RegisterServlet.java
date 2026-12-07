package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.User;
import com.maleesha.skillhub.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = Validator.clean(request.getParameter("fullName"));
        String username = Validator.clean(request.getParameter("username"));
        String email = Validator.clean(request.getParameter("email")).toLowerCase();
        String password = request.getParameter("password"); // never trimmed or changed
        String confirmPassword = request.getParameter("confirmPassword");

        DataStore store = (DataStore) getServletContext().getAttribute("store");

        if (fullName.isEmpty() || username.isEmpty() || email.isEmpty() || Validator.isBlank(password)) {
            request.setAttribute("error", "All fields are required");
        } else if (!Validator.isPersonName(fullName)) {
            request.setAttribute("error", "Full name can only contain letters, spaces, dots, apostrophes and dashes (2-60 characters)");
        } else if (!Validator.isUsername(username)) {
            // no '@' allowed, so the login page can tell a username from an email
            request.setAttribute("error", "Username must be 3-20 characters: letters, numbers, dot, underscore or dash");
        } else if (!Validator.isEmail(email)) {
            request.setAttribute("error", "Please enter a valid email address");
        } else if (!Validator.isStrongPassword(password)) {
            request.setAttribute("error", "Password must be 6-64 characters and contain at least one letter and one number");
        } else if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match");
        } else {
            // the checks and the add happen together so two people cannot register the same name at once
            synchronized (store) {
                if (store.findUser(username) != null) {
                    request.setAttribute("error", "Username already exists");
                } else if (store.findUserByEmail(email) != null) {
                    request.setAttribute("error", "An account with this email already exists");
                } else {
                    store.addUser(new User(username, email, password, fullName, "STUDENT"));
                    response.sendRedirect(request.getContextPath() + "/login?registered=true");
                    return;
                }
            }
        }

        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }
}
