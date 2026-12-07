# SkillHub Training Portal – Video Script

**Length:** about 9 minutes (the limit is 5–10 minutes)
**Format:** MP4, in English, with your face on camera the whole time

## Before you record

- Start the app from IntelliJ (`Main.java`). Open `http://localhost:8080/SkillHub/` in the browser.
- Log out of every account so you start on a clean screen.
- Open these files in IntelliJ, so you can click on them quickly:
  - `web.xml`
  - `AuthFilter.java`
  - `LoginServlet.java`
  - `TrainerServlet.java`
  - `AppContextListener.java`
  - `SessionListener.java`
  - `trainers.jsp`
- Keep your ID card next to you.
- Read the script a few times out loud. You do not need to say it word for word. Saying it in your own way sounds more natural.

**How to read this script:**
- Lines in *italics* tell you what to show on the screen. Do not read them out.
- Normal lines are what you say.
- A **/** means take a short breath.

---

## 1. Introduction and ID (0:00 – 0:30)

*Camera on your face. Hold your ID card up to the camera for 3–4 seconds.*

Hello. / My name is Maleesha Pramud.
This is my ID card.
My student ID is [your student ID]. / My batch is [your batch].

This video is for the unit Web Component Development One.
I will explain my project. / It is called the SkillHub Training Portal.

---

## 2. Requirements analysis (0:30 – 1:30)

*Show the home page of the app.*

SkillHub Training Academy is a training centre.
They do a lot of their work by hand. / Student registration is done by hand. / Enrolments and attendance are also kept by hand.
This takes a lot of time. / It also causes mistakes.

So I built a web portal for them.

The system has two main users. / Students and the admin.

A student can create an account. / They can log in with a username or an email.
They can see the courses. / They can enrol in a course.
They can also check their own attendance.

The admin can manage trainers and courses.
The admin can add them. / Edit them. / And delete them.
The admin can also remove students. / And mark attendance.

There was one big rule in the assignment.
I could not use a database.
So all the data is kept in memory. / It is kept in Java lists.
This means the data resets when the server restarts.
I wrote this down as an assumption in my report.
I made a few other assumptions too. / For example, there is only one admin account. / And trainers do not log in.

---

## 3. Application structure (1:30 – 2:20)

*Show the project folders in IntelliJ.*

I used the MVC pattern. / That means Model, View and Controller.

The model is in the model package.
It has simple Java classes. / User. / Trainer. / Course. / Enrolment. / And Attendance.
There is also a class called DataStore. / It holds all the lists.

The controllers are the servlets. / They are in the servlet package.

The views are the JSP pages.

*Open the WEB-INF / views folder.*

I put most JSP pages inside the WEB-INF folder.
A browser cannot open files in WEB-INF directly.
So these pages can only be shown through a servlet.

I also have a filter package. / A listener package. / And a util package for input checks.

---

## 4. Quick demo (2:20 – 3:50)

*Go to the register page. Type a bad email and click Create account.*

Here is the register page.
If I type a wrong email, / the server shows an error.

*Log in as `student1` / `1234`.*

Now I log in as a student.
This is the student dashboard.
It shows my courses and my attendance rate.

*Open Courses. Click "Enrol now" on a course.*

This is the course list.
When I click Enrol, / it asks me to confirm first.

*Click Enrol. Then click Sign out and confirm.*

Now I sign out. / And I log in as the admin.

*Log in as `admin` / `admin123`. Open Trainers.*

This is the trainers page.
The admin can add a trainer here. / Or edit one. / Or delete one.

*Open Attendance. Pick a course.*

This is the attendance page.
First I pick a course.
Then only the students in that course are shown.
The date is set to today by default.

---

## 5. Servlet development (3:50 – 4:50)

*Open `web.xml` and scroll to the servlets.*

My project has nine servlets.
Each servlet is set up in web dot xml.
Each one has a name. / And a URL.

*Open `TrainerServlet.java`.*

This is the trainer servlet.
The doGet method shows the page.
The doPost method handles the form.
The form sends an action. / Add. / Update. / Or delete.

Before saving anything, / the servlet checks the input.
I put all the rules in one class. / It is called Validator.
This way the same rules are used everywhere.

Now the servlet life cycle.
Tomcat creates only one object of each servlet.
First it calls init. / This runs only once.
Then it calls service for every request.
Service calls doGet or doPost.
At the end it calls destroy.

*Open `LoginServlet.java` and point at `init()`.*

In the login servlet, / I use init to read settings from web dot xml.
This uses ServletConfig.

---

## 6. JSP development (4:50 – 5:30)

*Open `trainers.jsp`.*

I have eleven JSP pages.
I did not write Java code inside them.
I used JSTL tags and EL instead.

For example, / c colon forEach makes the table rows.
And c colon out prints the data.
c colon out is important for safety.
If someone types a script tag, / it shows as plain text. / It does not run.

The menu is in one file. / It is called header dot JSP.
I add it to each page with jsp include.

---

## 7. RequestDispatcher (5:30 – 6:00)

*Point at the `forward(...)` line in `TrainerServlet.java`.*

Every servlet uses RequestDispatcher.
It forwards the request to a JSP page.
The servlet puts data in the request first.
Then the JSP reads that data.

With forward, / the URL in the browser does not change.

After login and logout, / I use a redirect instead.
This stops the form from being sent twice / if the user refreshes the page.

---

## 8. Listeners (6:00 – 6:40)

*Open `AppContextListener.java`.*

I have two listeners.

The first one is a ServletContext listener.
It runs once / when the app starts.
It creates the DataStore. / It adds some sample data.
Then it saves the DataStore in the ServletContext.
So every servlet can use the same data.

*Open `SessionListener.java`.*

The second one is a session listener.
It counts the active sessions.
When a session starts, / it adds one.
When a session ends, / it takes away one.
The admin dashboard shows this number.

---

## 9. Session management (6:40 – 7:30)

*Show the login part of `LoginServlet.java`.*

When a user logs in, / I first remove the old session.
Then I make a new session.
This gives the user a new session ID.
It stops an attack called session fixation.

I save the user object in the session.
The session times out after thirty minutes.

For session tracking, / I mainly use cookies.
The session ID is kept in a cookie called J Session ID.
I set this cookie to HTTP only. / So JavaScript cannot read it.

I also have a remember me cookie.
It only saves the username. / It never saves the password.

When the user logs out, / the session is removed.

---

## 10. Security (7:30 – 8:20)

*Open `AuthFilter.java`.*

This is my filter.
It protects all student pages. / And all admin pages.

First it checks if the user is logged in.
If not, / it sends them to the login page.

Then it checks the role.
If a student opens an admin page, / they get a 403 error.

*In the browser, log in as a student and open `/admin/dashboard` to show the 403 page.*

You can see it here.

*Go back to `web.xml` and show the security-constraint.*

In web dot xml / I only allow GET and POST.
Other methods like PUT and DELETE are blocked.

I also check every input on the server.
And I show friendly error pages / for 403, 404 and 500 errors.

---

## 11. Deployment (8:20 – 8:50)

*Show the Maven panel. Run `package`. Show `SkillHub.war` in the target folder.*

To deploy the app, / I build it with Maven.
This makes a WAR file. / It is called SkillHub dot war.
I copy this file into the webapps folder of Tomcat.
Then I start Tomcat.
Tomcat opens the WAR file / and runs the app.

For testing, / I also made a Main class.
It starts Tomcat from IntelliJ. / So I can test faster.

---

## 12. Key decisions and closing (8:50 – 9:30)

*Camera on your face.*

Now my main technical decisions.

One. / I used MVC. / This keeps the code clean.
Two. / I kept the JSP pages in WEB-INF. / So users cannot open them directly.
Three. / I used one filter for login and role checks. / So I did not repeat code in every servlet.
Four. / I kept the data in the ServletContext. / Because a database was not allowed.

In the future, / I would like to add a database. / And hash the passwords.

That is the end of my video.
Thank you for watching.

---

## Pronunciation help

| Word | Say it like |
|---|---|
| Servlet | **SERV**-let |
| Jakarta | ja-**KAR**-ta |
| Tomcat | **TOM**-cat |
| JSP | J – S – P |
| JSTL | J – S – T – L |
| `web.xml` | web dot X – M – L |
| `JSESSIONID` | J session I – D |
| WAR file | "war" file (like the word war) |
| Enrolment | en-**ROLL**-ment |
| Validator | **VAL**-ih-day-tor |
| Fixation | fix-**AY**-shun |

**Tip:** If you make a mistake, stop for two seconds. Then say the sentence again. You can cut the mistake out later.
