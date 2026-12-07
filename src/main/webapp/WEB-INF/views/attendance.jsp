<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Attendance - SkillHub</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/logo.svg">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/app.js" defer></script>
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="app">
    <jsp:include page="header.jsp">
        <jsp:param name="active" value="attendance"/>
    </jsp:include>

    <main class="main">
        <div class="page-header">
            <div>
                <h1>Attendance</h1>
                <p>Record attendance for students enrolled in a course.</p>
            </div>
        </div>

        <c:if test="${not empty message}"><div class="alert alert-success"><c:out value="${message}"/></div></c:if>
        <c:if test="${not empty error}"><div class="alert alert-error"><c:out value="${error}"/></div></c:if>

        <div class="card">
            <div class="card-header"><h2>Mark attendance</h2></div>
            <div class="card-body">
                <form action="${ctx}/admin/attendance" method="post" class="form-grid">
                    <%-- 1. choose the course: the page reloads (GET ?courseId=..) and the
                         servlet sends back only the students enrolled in that course --%>
                    <div class="field">
                        <label for="courseId">Course</label>
                        <select class="input" id="courseId" name="courseId" required
                                onchange="location.href='${ctx}/admin/attendance?courseId=' + this.value">
                            <option value="">Select course</option>
                            <c:forEach var="course" items="${courses}">
                                <option value="${course.id}" ${selectedCourse.id == course.id ? 'selected' : ''}><c:out value="${course.name}"/></option>
                            </c:forEach>
                        </select>
                    </div>
                    <%-- 2. choose a student enrolled in that course --%>
                    <div class="field">
                        <label for="username">Student</label>
                        <select class="input" id="username" name="username" required ${empty selectedCourse ? 'disabled' : ''}>
                            <c:choose>
                                <c:when test="${empty selectedCourse}">
                                    <option value="">Select a course first</option>
                                </c:when>
                                <c:when test="${empty students}">
                                    <option value="">No students enrolled</option>
                                </c:when>
                                <c:otherwise>
                                    <option value="">Select student</option>
                                    <c:forEach var="s" items="${students}">
                                        <option value="<c:out value='${s.username}'/>"><c:out value="${s.fullName}"/></option>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </select>
                    </div>
                    <div class="field">
                        <label for="date">Date</label>
                        <%-- today's date by default (set by the servlet) --%>
                        <input class="input" id="date" type="date" name="date" min="${minDate}" max="${today}"
                               value="<c:out value='${not empty param.date ? param.date : today}'/>" required>
                    </div>
                    <div class="field">
                        <label for="present">Status</label>
                        <select class="input" id="present" name="present">
                            <option value="true">Present</option>
                            <option value="false">Absent</option>
                        </select>
                    </div>
                    <button class="btn btn-primary" type="submit" ${empty students ? 'disabled' : ''}>Save record</button>
                </form>
            </div>
        </div>

        <div class="card">
            <div class="card-header"><h2>Attendance records</h2><span>${records.size()} records</span></div>
            <c:choose>
                <c:when test="${empty records}">
                    <div class="empty">No attendance records yet.</div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrap">
                        <table>
                            <thead><tr><th>Date</th><th>Student</th><th>Course</th><th class="right">Status</th></tr></thead>
                            <tbody>
                            <c:forEach var="a" items="${records}">
                                <tr>
                                    <td class="cell-muted"><c:out value="${a.date}"/></td>
                                    <td class="cell-title"><c:out value="${a.username}"/></td>
                                    <td class="cell-muted"><c:out value="${a.course.name}"/></td>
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
