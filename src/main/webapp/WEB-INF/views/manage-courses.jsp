<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Courses - SkillHub</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/logo.svg">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/app.js" defer></script>
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="app">
    <jsp:include page="header.jsp">
        <jsp:param name="active" value="courses"/>
    </jsp:include>

    <main class="main">
        <div class="page-header">
            <div>
                <h1>Courses</h1>
                <p>Add, edit and remove the programmes students can enrol in.</p>
            </div>
        </div>

        <c:if test="${not empty message}"><div class="alert alert-success"><c:out value="${message}"/></div></c:if>
        <c:if test="${not empty error}"><div class="alert alert-error"><c:out value="${error}"/></div></c:if>

        <%-- the same form is used to add a course and to edit one --%>
        <div class="card">
            <div class="card-header">
                <h2>${empty editCourse ? 'Add a new course' : 'Edit course'}</h2>
                <c:if test="${not empty editCourse}"><a href="${ctx}/admin/courses">Cancel</a></c:if>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${empty trainers}">
                        <div class="empty">Add a trainer first: <a href="${ctx}/admin/trainers">Trainers</a></div>
                    </c:when>
                    <c:otherwise>
                        <form action="${ctx}/admin/courses" method="post" class="form-grid">
                            <input type="hidden" name="action" value="${empty editCourse ? 'add' : 'update'}">
                            <input type="hidden" name="id" value="${editCourse.id}">
                            <div class="field">
                                <label for="name">Course name</label>
                                <input class="input" id="name" type="text" name="name" placeholder="e.g. Cloud Computing" minlength="2" maxlength="60"
                                       value="<c:out value='${editCourse.name}'/>" required>
                            </div>
                            <div class="field">
                                <label for="trainerId">Trainer</label>
                                <select class="input" id="trainerId" name="trainerId" required>
                                    <c:forEach var="t" items="${trainers}">
                                        <option value="${t.id}" ${editCourse.trainer.id == t.id ? 'selected' : ''}><c:out value="${t.name}"/></option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="field">
                                <label for="duration">Duration</label>
                                <input class="input" id="duration" type="text" name="duration" placeholder="e.g. 2 Months" maxlength="20"
                                       pattern="[1-9][0-9]? ([Dd]ays?|[Ww]eeks?|[Mm]onths?|[Yy]ears?)"
                                       title="A number and a unit, e.g. 3 Months, 6 Weeks or 10 Days"
                                       value="<c:out value='${editCourse.duration}'/>" required>
                            </div>
                            <button class="btn btn-primary" type="submit">${empty editCourse ? 'Add course' : 'Save changes'}</button>
                        </form>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <div class="card">
            <div class="card-header"><h2>All courses</h2><span>${courses.size()} total</span></div>
            <c:choose>
                <c:when test="${empty courses}">
                    <div class="empty">No courses yet.</div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrap">
                        <table>
                            <thead><tr><th>ID</th><th>Course</th><th>Trainer</th><th>Duration</th><th class="right">Actions</th></tr></thead>
                            <tbody>
                            <c:forEach var="course" items="${courses}">
                                <tr>
                                    <td class="cell-muted">#${course.id}</td>
                                    <td class="cell-title"><c:out value="${course.name}"/></td>
                                    <td class="cell-muted"><c:out value="${course.trainer.name}"/></td>
                                    <td class="cell-muted"><c:out value="${course.duration}"/></td>
                                    <td class="right">
                                        <div class="row-actions">
                                            <a class="btn btn-ghost" href="${ctx}/admin/courses?edit=${course.id}">Edit</a>
                                            <form action="${ctx}/admin/courses" method="post"
                                                  data-confirm-title="Delete course?" data-confirm-button="Delete"
                                                  data-confirm="<c:out value='${course.name}'/> will be deleted together with its enrolments and attendance records.">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" value="${course.id}">
                                                <button class="btn btn-ghost-danger" type="submit">Delete</button>
                                            </form>
                                        </div>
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
