package com.maleesha.skillhub.servlet;

import com.maleesha.skillhub.model.DataStore;
import com.maleesha.skillhub.model.User;
import com.maleesha.skillhub.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

public class LoginServlet extends HttpServlet {

    private int sessionTimeoutMinutes;
    private int rememberMeDays;

    /**
     * Called once by the container when the servlet is created.
     * Reads this servlet's own init-params from web.xml (ServletConfig).
     */
    @Override
    public void init() throws ServletException {
        sessionTimeoutMinutes = Integer.parseInt(getServletConfig().getInitParameter("sessionTimeoutMinutes"));
        rememberMeDays = Integer.parseInt(getServletConfig().getInitParameter("rememberMeDays"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = Validator.clean(request.getParameter("username"));
        String password = request.getParameter("password");
        boolean remember = request.getParameter("remember") != null;

        DataStore store = (DataStore) getServletContext().getAttribute("store");

        // very long values are rejected straight away (no user has a 100+ character name or password)
        User user = null;
        if (!username.isEmpty() && username.length() <= 100
                && password != null && !password.isEmpty() && password.length() <= 64) {
            user = store.login(username, password);
        }

        if (user == null) {
            request.setAttribute("error", "Invalid username / email or password");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        // create a new session for the logged in user
        HttpSession oldSession = request.getSession(false);
        if (oldSession != null) {
            oldSession.invalidate(); // avoid session fixation
        }
        HttpSession session = request.getSession(true);
        session.setAttribute("user", user);
        session.setMaxInactiveInterval(sessionTimeoutMinutes * 60);

        // "Remember me" cookie - only stores the username (never the password)
        Cookie cookie = new Cookie("rememberUser", user.getUsername());
        cookie.setPath(request.getContextPath());
        cookie.setHttpOnly(true);
        cookie.setMaxAge(remember ? rememberMeDays * 24 * 60 * 60 : 0); // 0 = delete the cookie
        response.addCookie(cookie);

        // encodeRedirectURL adds the session id to the URL if the browser does not accept cookies
        // (URL rewriting). Here web.xml uses COOKIE tracking mode, so the URL stays the same.
        String target = user.isAdmin() ? "/admin/dashboard" : "/student/dashboard";
        response.sendRedirect(response.encodeRedirectURL(request.getContextPath() + target));
    }
}
