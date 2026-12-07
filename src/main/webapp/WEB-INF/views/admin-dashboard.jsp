<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Dashboard - SkillHub</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/logo.svg">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/app.js" defer></script>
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
                <p>Overview of ${applicationScope.academyName}.</p>
            </div>
            <a class="btn btn-secondary" href="${ctx}/admin/courses">Manage courses</a>
        </div>

        <c:if test="${not empty message}"><div class="alert alert-success"><c:out value="${message}"/></div></c:if>
        <c:if test="${not empty error}"><div class="alert alert-error"><c:out value="${error}"/></div></c:if>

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
                <div class="stat-top">Trainers
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                </div>
                <div class="stat-value">${trainers.size()}</div>
            </div>
            <div class="stat">
                <div class="stat-top">Active sessions
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg>
                </div>
                <div class="stat-value">${applicationScope.activeUsers}</div>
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
                            <thead><tr><th>Full name</th><th>Username</th><th>Email</th><th class="right">Action</th></tr></thead>
                            <tbody>
                            <c:forEach var="s" items="${students}">
                                <tr>
                                    <td class="cell-title"><c:out value="${s.fullName}"/></td>
                                    <td class="cell-muted"><c:out value="${s.username}"/></td>
                                    <td class="cell-muted"><c:out value="${s.email}"/></td>
                                    <td class="right">
                                        <form action="${ctx}/admin/dashboard" method="post"
                                              data-confirm-title="Remove student?" data-confirm-button="Remove"
                                              data-confirm="<c:out value='${s.fullName}'/> will be removed together with their enrolments and attendance records.">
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
