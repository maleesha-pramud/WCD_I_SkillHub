<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Courses - SkillHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="header.jsp"/>

<div class="container">
    <h2>Available Courses</h2>

    <c:if test="${not empty message}"><p class="success"><c:out value="${message}"/></p></c:if>
    <c:if test="${not empty error}"><p class="error">${error}</p></c:if>

    <table>
        <tr><th>ID</th><th>Course</th><th>Trainer</th><th>Duration</th><th></th></tr>
        <c:forEach var="course" items="${courses}">
            <tr>
                <td>${course.id}</td>
                <td><c:out value="${course.name}"/></td>
                <td><c:out value="${course.trainer}"/></td>
                <td><c:out value="${course.duration}"/></td>
                <td>
                    <form action="${pageContext.request.contextPath}/student/courses" method="post">
                        <input type="hidden" name="courseId" value="${course.id}">
                        <button type="submit">Enrol</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>

    <p>You are enrolled in ${enrolments.size()} course(s).</p>
</div>
</body>
</html>
