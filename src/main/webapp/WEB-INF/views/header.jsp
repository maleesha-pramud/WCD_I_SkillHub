<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<div class="header">
    <span class="logo">${applicationScope.academyName}</span>
    <c:if test="${not empty sessionScope.user}">
        <span class="nav">
            <c:choose>
                <c:when test="${sessionScope.user.admin}">
                    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
                    <a href="${pageContext.request.contextPath}/admin/attendance">Attendance</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/student/dashboard">Dashboard</a>
                    <a href="${pageContext.request.contextPath}/student/courses">Courses</a>
                </c:otherwise>
            </c:choose>
            | Hi, <c:out value="${sessionScope.user.fullName}"/>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </span>
    </c:if>
</div>
