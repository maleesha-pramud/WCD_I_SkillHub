<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard - SkillHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="header.jsp"/>

<div class="container">
    <h2>Welcome, <c:out value="${sessionScope.user.fullName}"/></h2>

    <h3>My Courses</h3>
    <c:choose>
        <c:when test="${empty enrolments}">
            <p>You have not enrolled in any course yet.
                <a href="${pageContext.request.contextPath}/student/courses">Browse courses</a></p>
        </c:when>
        <c:otherwise>
            <table>
                <tr><th>Course</th><th>Trainer</th><th>Duration</th></tr>
                <c:forEach var="e" items="${enrolments}">
                    <tr>
                        <td><c:out value="${e.course.name}"/></td>
                        <td><c:out value="${e.course.trainer}"/></td>
                        <td><c:out value="${e.course.duration}"/></td>
                    </tr>
                </c:forEach>
            </table>
        </c:otherwise>
    </c:choose>

    <h3>My Attendance</h3>
    <c:choose>
        <c:when test="${empty attendance}">
            <p>No attendance records yet.</p>
        </c:when>
        <c:otherwise>
            <table>
                <tr><th>Date</th><th>Course</th><th>Status</th></tr>
                <c:forEach var="a" items="${attendance}">
                    <tr>
                        <td>${a.date}</td>
                        <td><c:out value="${a.course.name}"/></td>
                        <td>${a.present ? 'Present' : 'Absent'}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>
