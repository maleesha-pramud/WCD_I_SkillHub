<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Attendance - SkillHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="header.jsp"/>

<div class="container">
    <h2>Mark Attendance</h2>

    <c:if test="${not empty message}"><p class="success">${message}</p></c:if>
    <c:if test="${not empty error}"><p class="error"><c:out value="${error}"/></p></c:if>

    <form action="${pageContext.request.contextPath}/admin/attendance" method="post" class="inline">
        <select name="username" required>
            <option value="">-- Student --</option>
            <c:forEach var="s" items="${students}">
                <option value="<c:out value='${s.username}'/>"><c:out value="${s.fullName}"/></option>
            </c:forEach>
        </select>

        <select name="courseId" required>
            <option value="">-- Course --</option>
            <c:forEach var="course" items="${courses}">
                <option value="${course.id}"><c:out value="${course.name}"/></option>
            </c:forEach>
        </select>

        <input type="date" name="date" required>

        <select name="present">
            <option value="true">Present</option>
            <option value="false">Absent</option>
        </select>

        <button type="submit">Save</button>
    </form>

    <h3>Attendance Records</h3>
    <table>
        <tr><th>Date</th><th>Student</th><th>Course</th><th>Status</th></tr>
        <c:forEach var="a" items="${records}">
            <tr>
                <td>${a.date}</td>
                <td><c:out value="${a.username}"/></td>
                <td><c:out value="${a.course.name}"/></td>
                <td>${a.present ? 'Present' : 'Absent'}</td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
