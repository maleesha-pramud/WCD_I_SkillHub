<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Create account - SkillHub</title>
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
            <h2>Start learning with SkillHub today.</h2>
            <p>Create your student account to browse programmes and enrol online.</p>
        </div>
        <small>&copy; 2026 ${applicationScope.academyName}</small>
    </aside>

    <main class="auth-main">
        <div class="auth-card">
            <h1>Create account</h1>
            <p class="lead">It only takes a minute.</p>

            <c:if test="${not empty error}"><div class="alert alert-error"><c:out value="${error}"/></div></c:if>

            <form action="${ctx}/register" method="post">
                <div class="field">
                    <label for="fullName">Full name</label>
                    <input class="input" id="fullName" type="text" name="fullName" value="<c:out value='${param.fullName}'/>"
                           minlength="2" maxlength="60" autocomplete="name" required>
                </div>
                <div class="field">
                    <label for="username">Username</label>
                    <input class="input" id="username" type="text" name="username" value="<c:out value='${param.username}'/>"
                           minlength="3" maxlength="20" pattern="[A-Za-z0-9._\-]{3,20}" autocomplete="username"
                           title="3-20 characters: letters, numbers, dot, underscore or dash" required>
                    <small class="hint">3-20 characters: letters, numbers, . _ -</small>
                </div>
                <div class="field">
                    <label for="email">Email</label>
                    <input class="input" id="email" type="email" name="email" placeholder="you@example.com" value="<c:out value='${param.email}'/>"
                           maxlength="100" autocomplete="email" required>
                </div>
                <div class="field">
                    <label for="password">Password</label>
                    <input class="input" id="password" type="password" name="password" minlength="6" maxlength="64"
                           autocomplete="new-password" required>
                    <small class="hint">At least 6 characters, with a letter and a number</small>
                </div>
                <div class="field">
                    <label for="confirmPassword">Confirm password</label>
                    <input class="input" id="confirmPassword" type="password" name="confirmPassword" minlength="6" maxlength="64"
                           autocomplete="new-password" required>
                </div>
                <button class="btn btn-primary btn-block" type="submit">Create account</button>
            </form>

            <p class="switch">Already have an account? <a href="${ctx}/login">Sign in</a></p>
        </div>
    </main>
</div>
</body>
</html>
