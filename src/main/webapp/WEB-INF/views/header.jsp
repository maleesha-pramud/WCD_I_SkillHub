<%-- Sidebar navigation, included in every logged-in page with jsp:include --%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="user" value="${sessionScope.user}"/>

<aside class="sidebar">
    <a class="brand" href="${ctx}/"><img class="brand-logo" src="${ctx}/img/logo.svg" alt="" width="32" height="32"><span class="brand-name">Skill<span>Hub</span></span></a>

    <p class="nav-label">Menu</p>
    <nav class="nav">
        <c:choose>
            <c:when test="${user.admin}">
                <a class="nav-link ${param.active == 'dashboard' ? 'active' : ''}" href="${ctx}/admin/dashboard">
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/></svg>
                    Dashboard
                </a>
                <a class="nav-link ${param.active == 'courses' ? 'active' : ''}" href="${ctx}/admin/courses">
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5V5a2 2 0 0 1 2-2h14v16H6.5a2.5 2.5 0 0 0 0 5H20"/></svg>
                    Courses
                </a>
                <a class="nav-link ${param.active == 'attendance' ? 'active' : ''}" href="${ctx}/admin/attendance">
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 11l3 3L22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></svg>
                    Attendance
                </a>
                <a class="nav-link ${param.active == 'trainers' ? 'active' : ''}" href="${ctx}/admin/trainers">
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                    Trainers
                </a>
            </c:when>
            <c:otherwise>
                <a class="nav-link ${param.active == 'dashboard' ? 'active' : ''}" href="${ctx}/student/dashboard">
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/></svg>
                    Dashboard
                </a>
                <a class="nav-link ${param.active == 'courses' ? 'active' : ''}" href="${ctx}/student/courses">
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5V5a2 2 0 0 1 2-2h14v16H6.5a2.5 2.5 0 0 0 0 5H20"/></svg>
                    Courses
                </a>
            </c:otherwise>
        </c:choose>
    </nav>

    <div class="sidebar-footer">
        <div class="user">
            <span class="avatar">${fn:toUpperCase(fn:substring(user.fullName, 0, 1))}</span>
            <div>
                <strong><c:out value="${user.fullName}"/></strong>
                <small>${user.admin ? 'Administrator' : 'Student'}</small>
            </div>
        </div>
        <a class="nav-link" href="${ctx}/logout" data-confirm="You will need to sign in again to continue."
           data-confirm-title="Sign out?" data-confirm-button="Sign out" data-confirm-type="primary">
            <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="M16 17l5-5-5-5"/><path d="M21 12H9"/></svg>
            Sign out
        </a>
    </div>
</aside>
