<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - SkillHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="container small">
    <h2>Login</h2>

    <c:if test="${not empty error}"><p class="error">${error}</p></c:if>
    <c:if test="${param.logout == 'true'}"><p class="success">You have logged out.</p></c:if>
    <c:if test="${param.registered == 'true'}"><p class="success">Registration successful. Please login.</p></c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <label>Username</label>
        <input type="text" name="username" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit">Login</button>
    </form>

    <p>No account? <a href="${pageContext.request.contextPath}/register">Register here</a></p>
</div>
</body>
</html>
