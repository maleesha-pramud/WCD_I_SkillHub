<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard - SkillHub</title>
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
                <h1>Welcome back, <c:out value="${sessionScope.user.fullName}"/></h1>
                <p>Here's an overview of your learning progress.</p>
            </div>
            <a class="btn btn-primary" href="${ctx}/student/courses">Browse courses</a>
        </div>

        <div class="stats">
            <div class="stat">
                <div class="stat-top">Enrolled courses
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5V5a2 2 0 0 1 2-2h14v16H6.5a2.5 2.5 0 0 0 0 5H20"/></svg>
                </div>
                <div class="stat-value">${enrolments.size()}</div>
            </div>
            <div class="stat">
                <div class="stat-top">Classes recorded
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                </div>
                <div class="stat-value">${attendance.size()}</div>
            </div>
            <div class="stat">
                <div class="stat-top">Attendance rate
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg>
                </div>
                <div class="stat-value">${attendanceRate}%</div>
            </div>
        </div>

        <div class="card">
            <div class="card-header"><h2>My courses</h2><span>${enrolments.size()} enrolled</span></div>
            <c:choose>
                <c:when test="${empty enrolments}">
                    <div class="empty">You haven't enrolled in any course yet.
                        <a href="${ctx}/student/courses">Browse courses</a></div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrap">
                        <table>
                            <thead><tr><th>Course</th><th>Trainer</th><th>Duration</th><th class="right">Status</th></tr></thead>
                            <tbody>
                            <c:forEach var="e" items="${enrolments}">
                                <tr>
                                    <td class="cell-title"><c:out value="${e.course.name}"/></td>
                                    <td class="cell-muted"><c:out value="${e.course.trainer.name}"/></td>
                                    <td class="cell-muted"><c:out value="${e.course.duration}"/></td>
                                    <td class="right"><span class="badge badge-primary">Enrolled</span></td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="card">
            <div class="card-header"><h2>Attendance history</h2></div>
            <c:choose>
                <c:when test="${empty attendance}">
                    <div class="empty">No attendance records yet.</div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrap">
                        <table>
                            <thead><tr><th>Date</th><th>Course</th><th class="right">Status</th></tr></thead>
                            <tbody>
                            <c:forEach var="a" items="${attendance}">
                                <tr>
                                    <td class="cell-muted"><c:out value="${a.date}"/></td>
                                    <td class="cell-title"><c:out value="${a.course.name}"/></td>
                                    <td class="right">
                                        <span class="badge ${a.present ? 'badge-success' : 'badge-danger'}">${a.present ? 'Present' : 'Absent'}</span>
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
