<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error - SkillHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="container small">
    <c:set var="code" value="${requestScope['jakarta.servlet.error.status_code']}"/>
    <h2>Error ${code}</h2>
    <c:choose>
        <c:when test="${code == 403}"><p>You do not have permission to access this page.</p></c:when>
        <c:when test="${code == 404}"><p>The page you requested was not found.</p></c:when>
        <c:otherwise><p>Something went wrong. Please try again.</p></c:otherwise>
    </c:choose>
    <a class="btn" href="${pageContext.request.contextPath}/">Go to Home</a>
</div>
</body>
</html>
