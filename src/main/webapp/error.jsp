<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Error - SkillHub</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/logo.svg">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/app.js" defer></script>
</head>
<body>
<c:set var="code" value="${requestScope['jakarta.servlet.error.status_code']}"/>

<div class="center-page">
    <div>
        <div class="code">${empty code ? 'Error' : code}</div>
        <c:choose>
            <c:when test="${code == 403}"><p>You don't have permission to access this page.</p></c:when>
            <c:when test="${code == 404}"><p>The page you're looking for was not found.</p></c:when>
            <c:otherwise><p>Something went wrong. Please try again.</p></c:otherwise>
        </c:choose>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/">Back to home</a>
    </div>
</div>
</body>
</html>
