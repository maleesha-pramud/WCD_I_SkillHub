package com.maleesha.skillhub.util;

import java.time.LocalDate;
import java.time.format.DateTimeParseException;

/**
 * All input validation rules in one place.
 * Every servlet checks its request parameters with these methods before using them
 * (the HTML "required" / "pattern" attributes only help the user, they can be bypassed).
 */
public final class Validator {

    // 3-20 letters, numbers, dot, underscore or dash (no spaces, no '@')
    public static final String USERNAME = "[A-Za-z0-9._-]{3,20}";

    // people's names: letters, spaces, dot, apostrophe, dash  e.g. "Mr. Saman Kumara"
    public static final String PERSON_NAME = "[\\p{L} .'-]{2,60}";

    // titles: letters, numbers and a few symbols  e.g. "C# & .NET", "UI / UX Design"
    public static final String TITLE = "[\\p{L}\\p{N} .,&/()+#'-]{2,60}";

    // e.g. "3 Months", "1 Week", "10 Days"
    public static final String DURATION = "(?i)[1-9][0-9]? (day|days|week|weeks|month|months|year|years)";

    private static final String EMAIL = "[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\\.[A-Za-z0-9-]+)*\\.[A-Za-z]{2,}";

    private Validator() {
    }

    /** Trims the value and turns several spaces into one. Returns "" for null. */
    public static String clean(String value) {
        return value == null ? "" : value.trim().replaceAll("\\s+", " ");
    }

    public static boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    public static boolean isUsername(String value) {
        return value != null && value.matches(USERNAME);
    }

    public static boolean isPersonName(String value) {
        return value != null && value.matches(PERSON_NAME);
    }

    public static boolean isTitle(String value) {
        return value != null && value.matches(TITLE);
    }

    public static boolean isDuration(String value) {
        return value != null && value.matches(DURATION);
    }

    public static boolean isEmail(String value) {
        return value != null && value.length() <= 100 && value.matches(EMAIL);
    }

    /** 6-64 characters with at least one letter and one number. */
    public static boolean isStrongPassword(String value) {
        return value != null
                && value.length() >= 6 && value.length() <= 64
                && value.matches(".*[A-Za-z].*")
                && value.matches(".*[0-9].*");
    }

    /** Returns the number, or -1 if the value is not a valid positive number. */
    public static int toId(String value) {
        try {
            int id = Integer.parseInt(clean(value));
            return id > 0 ? id : -1;
        } catch (NumberFormatException e) {
            return -1;
        }
    }

    /** Returns the date (format yyyy-MM-dd), or null if it is not a real date. */
    public static LocalDate toDate(String value) {
        try {
            return LocalDate.parse(clean(value));
        } catch (DateTimeParseException e) {
            return null;
        }
    }
}
