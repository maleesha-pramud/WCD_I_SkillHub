<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Courses - SkillHub</title>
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
                <h1>Course catalogue</h1>
                <p>Choose a programme and enrol with one click.</p>
            </div>
        </div>

        <c:if test="${not empty message}"><div class="alert alert-success"><c:out value="${message}"/></div></c:if>
        <c:if test="${not empty error}"><div class="alert alert-error"><c:out value="${error}"/></div></c:if>

        <div class="course-grid">
            <c:forEach var="course" items="${courses}">
                <div class="course">
                    <span class="course-code">COURSE #${course.id}</span>
                    <h3><c:out value="${course.name}"/></h3>
                    <div class="course-meta">
                        <span>
                            <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                            <span><c:out value="${course.trainer.name}"/>
                                <small>&middot; <c:out value="${course.trainer.specialisation}"/></small></span>
                        </span>
                        <span>
                            <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>
                            <c:out value="${course.duration}"/>
                        </span>
                    </div>
                    <c:choose>
                        <c:when test="${enrolledIds.contains(course.id)}">
                            <span class="badge badge-success">Enrolled</span>
                        </c:when>
                        <c:otherwise>
                            <form action="${ctx}/student/courses" method="post" data-confirm-type="primary"
                                  data-confirm-title="Enrol in this course?" data-confirm-button="Enrol"
                                  data-confirm="You are about to enrol in <c:out value='${course.name}'/> with <c:out value='${course.trainer.name}'/>.">
                                <input type="hidden" name="courseId" value="${course.id}">
                                <button class="btn btn-primary btn-sm btn-block" type="submit">Enrol now</button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:forEach>
        </div>
    </main>
</div>
</body>
</html>
