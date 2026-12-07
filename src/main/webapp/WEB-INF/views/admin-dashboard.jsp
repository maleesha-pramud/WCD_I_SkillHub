<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Dashboard - SkillHub</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="app">
    <jsp:include page="header.jsp">
        <jsp:param name="active" value="dashboard"/>
    </jsp:include>

    <main class="main">
        <div class="page-header">
            <div>
                <h1>Dashboard</h1>
                <p>Manage courses and students of ${applicationScope.academyName}.</p>
            </div>
            <a class="btn btn-secondary" href="${ctx}/admin/attendance">Mark attendance</a>
        </div>

        <c:if test="${not empty message}"><div class="alert alert-success">${message}</div></c:if>
        <c:if test="${not empty error}"><div class="alert alert-error">${error}</div></c:if>

        <div class="stats">
            <div class="stat">
                <div class="stat-top">Students
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                </div>
                <div class="stat-value">${students.size()}</div>
            </div>
            <div class="stat">
                <div class="stat-top">Courses
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5V5a2 2 0 0 1 2-2h14v16H6.5a2.5 2.5 0 0 0 0 5H20"/></svg>
                </div>
                <div class="stat-value">${courses.size()}</div>
            </div>
            <div class="stat">
                <div class="stat-top">Active sessions
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg>
                </div>
                <div class="stat-value">${applicationScope.activeUsers}</div>
            </div>
        </div>

        <div class="card">
            <div class="card-header"><h2>Add a new course</h2></div>
            <div class="card-body">
                <form action="${ctx}/admin/dashboard" method="post" class="form-grid">
                    <input type="hidden" name="action" value="addCourse">
                    <div class="field">
                        <label for="name">Course name</label>
                        <input class="input" id="name" type="text" name="name" placeholder="e.g. Cloud Computing" required>
                    </div>
                    <div class="field">
                        <label for="trainerId">Trainer</label>
                        <select class="input" id="trainerId" name="trainerId" required>
                            <c:forEach var="t" items="${trainers}">
                                <option value="${t.id}"><c:out value="${t.name}"/></option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="field">
                        <label for="duration">Duration</label>
                        <input class="input" id="duration" type="text" name="duration" placeholder="e.g. 2 Months" required>
                    </div>
                    <button class="btn btn-primary" type="submit">Add course</button>
                </form>
            </div>
        </div>

        <div class="card">
            <div class="card-header"><h2>Courses</h2><span>${courses.size()} total</span></div>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>ID</th><th>Course</th><th>Trainer</th><th>Duration</th></tr></thead>
                    <tbody>
                    <c:forEach var="course" items="${courses}">
                        <tr>
                            <td class="cell-muted">#${course.id}</td>
                            <td class="cell-title"><c:out value="${course.name}"/></td>
                            <td class="cell-muted"><c:out value="${course.trainer.name}"/></td>
                            <td class="cell-muted"><c:out value="${course.duration}"/></td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="card">
            <div class="card-header"><h2>Registered students</h2><span>${students.size()} total</span></div>
            <c:choose>
                <c:when test="${empty students}">
                    <div class="empty">No students registered yet.</div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrap">
                        <table>
                            <thead><tr><th>Full name</th><th>Username</th><th class="right">Action</th></tr></thead>
                            <tbody>
                            <c:forEach var="s" items="${students}">
                                <tr>
                                    <td class="cell-title"><c:out value="${s.fullName}"/></td>
                                    <td class="cell-muted"><c:out value="${s.username}"/></td>
                                    <td class="right">
                                        <form action="${ctx}/admin/dashboard" method="post"
                                              onsubmit="return confirm('Remove this student?');">
                                            <input type="hidden" name="action" value="deleteStudent">
                                            <input type="hidden" name="username" value="<c:out value='${s.username}'/>">
                                            <button class="btn btn-ghost-danger" type="submit">Remove</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>
</body>
</html>
