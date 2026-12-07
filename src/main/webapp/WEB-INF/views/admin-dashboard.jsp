<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - SkillHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="header.jsp"/>

<div class="container">
    <h2>Admin Dashboard</h2>

    <c:if test="${not empty message}"><p class="success">${message}</p></c:if>
    <c:if test="${not empty error}"><p class="error">${error}</p></c:if>

    <div class="stats">
        <div class="box">Students<br><b>${students.size()}</b></div>
        <div class="box">Courses<br><b>${courses.size()}</b></div>
        <div class="box">Active Sessions<br><b>${applicationScope.activeUsers}</b></div>
    </div>

    <h3>Add Course</h3>
    <form action="${pageContext.request.contextPath}/admin/dashboard" method="post" class="inline">
        <input type="hidden" name="action" value="addCourse">
        <input type="text" name="name" placeholder="Course name" required>
        <input type="text" name="trainer" placeholder="Trainer" required>
        <input type="text" name="duration" placeholder="Duration (e.g. 2 Months)" required>
        <button type="submit">Add</button>
    </form>

    <h3>Courses</h3>
    <table>
        <tr><th>ID</th><th>Course</th><th>Trainer</th><th>Duration</th></tr>
        <c:forEach var="course" items="${courses}">
            <tr>
                <td>${course.id}</td>
                <td><c:out value="${course.name}"/></td>
                <td><c:out value="${course.trainer}"/></td>
                <td><c:out value="${course.duration}"/></td>
            </tr>
        </c:forEach>
    </table>

    <h3>Registered Students</h3>
    <table>
        <tr><th>Username</th><th>Full Name</th><th></th></tr>
        <c:forEach var="s" items="${students}">
            <tr>
                <td><c:out value="${s.username}"/></td>
                <td><c:out value="${s.fullName}"/></td>
                <td>
                    <form action="${pageContext.request.contextPath}/admin/dashboard" method="post"
                          onsubmit="return confirm('Remove this student?');">
                        <input type="hidden" name="action" value="deleteStudent">
                        <input type="hidden" name="username" value="<c:out value='${s.username}'/>">
                        <button type="submit" class="danger">Remove</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
