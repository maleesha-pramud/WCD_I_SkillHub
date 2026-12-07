# SkillHub Training Portal

A simple Java EE web application for **SkillHub Training Academy** (HF2J – Web Component Development I).
Built with Servlets, JSP and JSTL, running on **Apache Tomcat 10.1** (Jakarta EE 10, Java 17).
No database is used – all data is kept in memory using Java EE scopes.

## Login accounts (sample data)

| Role    | Username   | Email               | Password   |
|---------|------------|---------------------|------------|
| Admin   | `admin`    | `admin@skillhub.lk` | `admin123` |
| Student | `student1` | `kamal@gmail.com`   | `1234`     |
| Student | `student2` | `nimali@gmail.com`  | `1234`     |

New students can also register from the Register page (full name, username, email, password).
You can sign in with either the username or the email.

## Features

- **Student**: register, login, view courses with their trainer, enrol in a course, view own courses and attendance, logout
- **Admin**: login, manage trainers and courses (create, view, edit, delete), view / remove students, mark attendance, see number of active sessions, logout

- **UI**: confirmation dialogs before delete / remove / enrol / sign out, toast messages, closable error alerts,
  show / hide password, and buttons that show a spinner while a form is sent (`js/app.js`, plain JavaScript)

## Run from IntelliJ (quick start)

1. Open the project in IntelliJ and let Maven load the dependencies.
2. Build once so the classes are compiled: Maven panel → Lifecycle → `compile` (or Build → Build Project).
3. Open `src/main/java/com/maleesha/skillhub/Main.java` and click the green ▶ Run button.
4. Open <http://localhost:8080/SkillHub/>.

`Main` starts an embedded Tomcat 10.1 using `src/main/webapp` and `target/classes`.
The working directory of the run configuration must be the project folder (IntelliJ's default).

## Build and deploy (WAR)

1. Build the WAR file (IntelliJ: Maven panel → Lifecycle → `package`, or from a terminal):
   ```
   mvn clean package
   ```
   This creates `target/SkillHub.war`.
2. Copy `SkillHub.war` into the `webapps` folder of Tomcat 10.1.
3. Start Tomcat (`bin/startup.bat`) and open <http://localhost:8080/SkillHub/>.

## Project structure

```
src/main/java/com/maleesha/skillhub
├── model      User, Trainer, Course, Enrolment, Attendance, DataStore (in-memory data)
├── listener   AppContextListener (loads sample data), SessionListener (counts sessions)
├── filter     AuthFilter (authentication + role authorisation)
├── util       Validator (input validation rules)
└── servlet    Login, Logout, Register, StudentDashboard, Course, Admin, Attendance,
               Trainer, ManageCourse
src/main/webapp
├── index.jsp, login.jsp, register.jsp, error.jsp   (public pages)
├── css/style.css
├── js/app.js                                       (dialogs, toasts, password toggle)
├── img/logo.svg                                    (logo, also used as the favicon)
└── WEB-INF
    ├── web.xml                                      (deployment descriptor)
    └── views  header.jsp, student-dashboard.jsp, courses.jsp,
               admin-dashboard.jsp, attendance.jsp,
               trainers.jsp, manage-courses.jsp      (only reachable through servlets)
```

## Where each requirement is implemented

| Requirement | Where |
|---|---|
| 9 Servlets (min 5) | `servlet` package, all mapped in `web.xml` |
| 11 JSP pages (min 6) | `webapp` and `WEB-INF/views` |
| Login / Logout | `LoginServlet`, `LogoutServlet` (`session.invalidate()`) |
| Session management | `user` stored in `HttpSession`, 30 min timeout, http-only cookie (`web.xml`) |
| Session tracking | session cookie (`JSESSIONID`), "remember me" cookie (`rememberUser`), hidden form fields, `encodeRedirectURL()` in `LoginServlet`, `SessionListener` counts active sessions |
| RequestDispatcher | every servlet forwards to its JSP with `getRequestDispatcher().forward()` |
| ServletContext | `DataStore` and `academyName` (context-param) kept in application scope |
| ServletConfig | `LoginServlet` reads its `init-param`s (`sessionTimeoutMinutes`, `rememberMeDays`) in `init()` |
| Listeners | `AppContextListener` (ServletContextListener), `SessionListener` (HttpSessionListener) |
| CRUD | `TrainerServlet` (`/admin/trainers`) and `ManageCourseServlet` (`/admin/courses`): add, list, edit (`?edit=id`), delete |
| Filter | `AuthFilter` on `/student/*` and `/admin/*` |
| Authentication | `AuthFilter` redirects to login if there is no user in session |
| Authorisation | `AuthFilter` returns 403 if a student opens `/admin/*` or admin opens `/student/*` |
| Security configuration | `security-constraint` in `web.xml` blocks every HTTP method except GET and POST; http-only cookies; JSPs hidden in `WEB-INF` |
| Attribute scopes | application (`store`, `activeUsers`), session (`user`), request (lists, messages), page (`ctx` in JSPs) |
| Input validation | `util/Validator` checks every request parameter on the server (format, length, real dates, ids that exist, no duplicates); forms have matching `maxlength` / `pattern` hints; all user text is printed with `<c:out>` (no XSS); UTF-8 request encoding in `web.xml` |
| Error handling | `error-page` entries for 403 / 404 / 500 → `error.jsp` |
| WAR deployment | `<packaging>war</packaging>` in `pom.xml` |

## Assumptions

- No database: data is stored in memory, so it resets when Tomcat restarts.
- Passwords are stored in plain text because this is a demo; a real system would hash them.
- Only one admin account, created at startup.
- Usernames and emails must both be unique. Usernames cannot contain `@`, so the login page knows whether you typed a username or an email.
- Trainers are managed by the admin (name, email, specialisation); each course has one trainer. Trainers do not log in.
- Attendance can only be marked for a student who is enrolled in that course.
- A trainer who still teaches a course cannot be deleted; change the course's trainer first.
- Deleting a course also deletes its enrolments and attendance records.

## Future improvements

- Use a database (MySQL) with a DAO layer.
- Hash passwords (e.g. BCrypt) and use HTTPS.
- Add trainer logins and reports.
