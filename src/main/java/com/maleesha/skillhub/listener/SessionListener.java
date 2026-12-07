package com.maleesha.skillhub.listener;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;

/**
 * Tracks how many sessions are currently active.
 * The count is kept in the ServletContext so the admin dashboard can show it.
 */
public class SessionListener implements HttpSessionListener {

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        changeCount(se.getSession().getServletContext(), 1);
        System.out.println("Session created: " + se.getSession().getId());
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        changeCount(se.getSession().getServletContext(), -1);
        System.out.println("Session destroyed: " + se.getSession().getId());
    }

    private synchronized void changeCount(ServletContext context, int value) {
        Integer count = (Integer) context.getAttribute("activeUsers");
        if (count == null) {
            count = 0;
        }
        count = Math.max(0, count + value);
        context.setAttribute("activeUsers", count);
    }
}
