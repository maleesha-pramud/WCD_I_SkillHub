<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>SkillHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="container">
    <h1>Welcome to ${applicationScope.academyName}</h1>
    <p>Online training management portal for students and administrators.</p>
    <p>View courses, enrol online, and check your attendance from anywhere.</p>

    <a class="btn" href="${pageContext.request.contextPath}/login">Login</a>
    <a class="btn" href="${pageContext.request.contextPath}/register">Register as a Student</a>
</div>
</body>
</html>
