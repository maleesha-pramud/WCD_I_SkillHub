package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.User;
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

        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        DataStore store = (DataStore) getServletContext().getAttribute("store");

        if (isEmpty(fullName) || isEmpty(username) || isEmpty(email) || isEmpty(password)) {
            request.setAttribute("error", "All fields are required");
        } else if (username.contains("@") || username.trim().contains(" ")) {
            // usernames cannot contain '@', so the login page can tell a username from an email
            request.setAttribute("error", "Username cannot contain spaces or '@'");
        } else if (!email.trim().matches("[^@\\s]+@[^@\\s]+\\.[^@\\s]+")) {
            request.setAttribute("error", "Please enter a valid email address");
        } else if (password.length() < 4) {
            request.setAttribute("error", "Password must have at least 4 characters");
        } else if (store.findUser(username) != null) {
            request.setAttribute("error", "Username already exists");
        } else if (store.findUserByEmail(email.trim()) != null) {
            request.setAttribute("error", "An account with this email already exists");
        } else {
            store.addUser(new User(username.trim(), email.trim().toLowerCase(), password, fullName.trim(), "STUDENT"));
            response.sendRedirect(request.getContextPath() + "/login?registered=true");
            return;
        }

        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}
