<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Trainers - SkillHub</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/logo.svg">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="${pageContext.request.contextPath}/js/app.js" defer></script>
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="app">
    <jsp:include page="header.jsp">
        <jsp:param name="active" value="trainers"/>
    </jsp:include>

    <main class="main">
        <div class="page-header">
            <div>
                <h1>Trainers</h1>
                <p>The people who teach at ${applicationScope.academyName}.</p>
            </div>
        </div>

        <c:if test="${not empty message}"><div class="alert alert-success"><c:out value="${message}"/></div></c:if>
        <c:if test="${not empty error}"><div class="alert alert-error"><c:out value="${error}"/></div></c:if>

        <%-- the same form is used to add a trainer and to edit one --%>
        <div class="card">
            <div class="card-header">
                <h2>${empty editTrainer ? 'Add a new trainer' : 'Edit trainer'}</h2>
                <c:if test="${not empty editTrainer}"><a href="${ctx}/admin/trainers">Cancel</a></c:if>
            </div>
            <div class="card-body">
                <form action="${ctx}/admin/trainers" method="post" class="form-grid">
                    <input type="hidden" name="action" value="${empty editTrainer ? 'add' : 'update'}">
                    <input type="hidden" name="id" value="${editTrainer.id}">
                    <div class="field">
                        <label for="name">Full name</label>
                        <input class="input" id="name" type="text" name="name" placeholder="e.g. Ms. Anne Perera" minlength="2" maxlength="60"
                               value="<c:out value='${editTrainer.name}'/>" required>
                    </div>
                    <div class="field">
                        <label for="email">Email</label>
                        <input class="input" id="email" type="email" name="email" placeholder="e.g. anne@skillhub.lk" maxlength="100"
                               value="<c:out value='${editTrainer.email}'/>" required>
                    </div>
                    <div class="field">
                        <label for="specialisation">Specialisation</label>
                        <input class="input" id="specialisation" type="text" name="specialisation" placeholder="e.g. Networking" minlength="2" maxlength="60"
                               value="<c:out value='${editTrainer.specialisation}'/>" required>
                    </div>
                    <button class="btn btn-primary" type="submit">${empty editTrainer ? 'Add trainer' : 'Save changes'}</button>
                </form>
            </div>
        </div>

        <div class="card">
            <div class="card-header"><h2>All trainers</h2><span>${trainers.size()} total</span></div>
            <c:choose>
                <c:when test="${empty trainers}">
                    <div class="empty">No trainers yet.</div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrap">
                        <table>
                            <thead><tr><th>Name</th><th>Email</th><th>Specialisation</th><th>Courses</th><th class="right">Actions</th></tr></thead>
                            <tbody>
                            <c:forEach var="t" items="${trainers}">
                                <tr>
                                    <td class="cell-title"><c:out value="${t.name}"/></td>
                                    <td class="cell-muted"><c:out value="${t.email}"/></td>
                                    <td class="cell-muted"><c:out value="${t.specialisation}"/></td>
                                    <td class="cell-muted">
                                        <c:set var="count" value="0"/>
                                        <c:forEach var="course" items="${courses}">
                                            <c:if test="${course.trainer.id == t.id}">
                                                <span class="badge badge-primary"><c:out value="${course.name}"/></span>
                                                <c:set var="count" value="${count + 1}"/>
                                            </c:if>
                                        </c:forEach>
                                        <c:if test="${count == 0}">No courses yet</c:if>
                                    </td>
                                    <td class="right">
                                        <div class="row-actions">
                                            <a class="btn btn-ghost" href="${ctx}/admin/trainers?edit=${t.id}">Edit</a>
                                            <form action="${ctx}/admin/trainers" method="post"
                                                  data-confirm-title="Delete trainer?" data-confirm-button="Delete"
                                                  data-confirm="<c:out value='${t.name}'/> will be deleted. This cannot be undone.">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" value="${t.id}">
                                                <button class="btn btn-ghost-danger" type="submit">Delete</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>
</body>
</html>
