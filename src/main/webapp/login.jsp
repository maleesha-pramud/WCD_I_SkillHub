<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sign in - SkillHub</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/logo.svg">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/app.js" defer></script>
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="auth">
    <aside class="auth-side">
        <a class="brand" href="${ctx}/"><img class="brand-logo" src="${ctx}/img/logo.svg" alt="" width="32" height="32"><span class="brand-name">Skill<span>Hub</span></span></a>
        <div>
            <h2>Welcome back to your learning portal.</h2>
            <p>Check your courses, enrolments and attendance in one place.</p>
        </div>
        <small>&copy; 2026 ${applicationScope.academyName}</small>
    </aside>

    <main class="auth-main">
        <div class="auth-card">
            <h1>Sign in</h1>
            <p class="lead">Enter your account details to continue.</p>

            <c:if test="${not empty error}"><div class="alert alert-error"><c:out value="${error}"/></div></c:if>
            <c:if test="${param.logout == 'true'}"><div class="alert alert-success">You have been signed out.</div></c:if>
            <c:if test="${param.registered == 'true'}"><div class="alert alert-success">Account created. Please sign in.</div></c:if>

            <form action="${ctx}/login" method="post">
                <div class="field">
                    <label for="username">Username or email</label>
                    <%-- pre-filled from the "rememberUser" cookie, if it exists --%>
                    <input class="input" id="username" type="text" name="username" placeholder="e.g. student1 or kamal@gmail.com" maxlength="100" autocomplete="username"
                           value="<c:out value='${cookie.rememberUser.value}'/>" required>
                </div>
                <div class="field">
                    <label for="password">Password</label>
                    <input class="input" id="password" type="password" name="password" maxlength="64" autocomplete="current-password" autofocus required>
                </div>
                <label class="check">
                    <input type="checkbox" name="remember" ${not empty cookie.rememberUser ? 'checked' : ''}>
                    Remember my username
                </label>
                <button class="btn btn-primary btn-block" type="submit">Sign in</button>
            </form>

            <p class="switch">New student? <a href="${ctx}/register">Create an account</a></p>

            <div class="demo">
                Demo accounts &mdash; Admin: <code>admin / admin123</code> &middot; Student: <code>student1 / 1234</code>
            </div>
        </div>
    </main>
</div>
</body>
</html>
