<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - SkillHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="container small">
    <h2>Student Registration</h2>

    <c:if test="${not empty error}"><p class="error">${error}</p></c:if>

    <form action="${pageContext.request.contextPath}/register" method="post">
        <label>Full Name</label>
        <input type="text" name="fullName" value="<c:out value='${param.fullName}'/>" required>

        <label>Username</label>
        <input type="text" name="username" value="<c:out value='${param.username}'/>" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit">Register</button>
    </form>

    <p>Already registered? <a href="${pageContext.request.contextPath}/login">Login</a></p>
</div>
</body>
</html>
