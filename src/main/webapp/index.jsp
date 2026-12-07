<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>SkillHub Training Academy</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/logo.svg">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/app.js" defer></script>
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<header class="topbar">
    <a class="brand" href="${ctx}/"><img class="brand-logo" src="${ctx}/img/logo.svg" alt="" width="32" height="32"><span class="brand-name">Skill<span>Hub</span></span></a>
    <nav class="links">
        <a class="btn btn-secondary btn-sm" href="${ctx}/login">Sign in</a>
        <a class="btn btn-primary btn-sm" href="${ctx}/register">Get started</a>
    </nav>
</header>

<section class="hero">
    <span class="eyebrow">${applicationScope.academyName}</span>
    <h1>Professional training, <span>managed in one place.</span></h1>
    <p>Browse programmes, enrol online and track your attendance - all from a single, secure learner portal.</p>
    <div class="actions">
        <a class="btn btn-primary" href="${ctx}/register">Create student account</a>
        <a class="btn btn-secondary" href="${ctx}/login">Sign in to portal</a>
    </div>
</section>

<section class="features">
    <div class="feature">
        <div class="feature-icon">
            <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5V5a2 2 0 0 1 2-2h14v16H6.5a2.5 2.5 0 0 0 0 5H20"/></svg>
        </div>
        <h3>Course catalogue</h3>
        <p>Technology, business and professional development programmes with trainer details.</p>
    </div>
    <div class="feature">
        <div class="feature-icon">
            <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 11l3 3L22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></svg>
        </div>
        <h3>Online enrolment</h3>
        <p>Enrol in a course with one click and see all your programmes on your dashboard.</p>
    </div>
    <div class="feature">
        <div class="feature-icon">
            <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
        </div>
        <h3>Secure access</h3>
        <p>Session-based login with role-based access for students and administrators.</p>
    </div>
</section>

<footer class="footer">&copy; 2026 ${applicationScope.academyName}</footer>
</body>
</html>
