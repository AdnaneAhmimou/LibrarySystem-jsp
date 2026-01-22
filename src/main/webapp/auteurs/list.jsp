<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <c:if test="${not empty param.lang}">
                <fmt:setLocale value="${param.lang}" scope="session" />
            </c:if>
            <fmt:setBundle basename="messages" />
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>
                    <fmt:message key="authors.title" />
                </title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            </head>

            <body>
                <jsp:include page="../navbar.jsp" />

                <div class="container">
                    <!-- Capture message in a variable to avoid nested quote issues -->
                    <c:set var="confirmMsg">
                        <fmt:message key="common.confirm_delete" />
                    </c:set>

                    <div class="flex-between mb-4">
                        <h1>
                            <fmt:message key="authors.title" />
                        </h1>
                        <c:if test="${sessionScope.user.role == 'Admin'}">
                            <a href="AuteurServlet?action=new" class="btn btn-primary">
                                <fmt:message key="authors.add_new" />
                            </a>
                        </c:if>
                    </div>

                    <div class="card mb-4">
                        <form action="AuteurServlet" method="get"
                            style="display: flex; gap: 1rem; align-items: flex-end;">
                            <input type="hidden" name="action" value="search">
                            <div style="flex: 1;">
                                <label>
                                    <fmt:message key="books.search_value" />
                                </label>
                                <input type="text" name="valeur"
                                    placeholder='<fmt:message key="authors.search_placeholder" />' required>
                            </div>
                            <button type="submit" class="btn btn-primary">
                                <fmt:message key="books.search_button" />
                            </button>
                        </form>
                    </div>

                    <div class="card" style="padding: 0; overflow: hidden;">
                        <table class="table" style="margin-top: 0;">
                            <thead>
                                <tr>
                                    <th>
                                        <fmt:message key="authors.table.id" />
                                    </th>
                                    <th>
                                        <fmt:message key="authors.table.lastname" />
                                    </th>
                                    <th>
                                        <fmt:message key="authors.table.firstname" />
                                    </th>
                                    <th>
                                        <fmt:message key="authors.table.gender" />
                                    </th>
                                    <c:if test="${sessionScope.user.role == 'Admin'}">
                                        <th>
                                            <fmt:message key="books.table.actions" />
                                        </th>
                                    </c:if>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="auteur" items="${auteurs}">
                                    <tr>
                                        <td>${auteur.matricule}</td>
                                        <td><strong>${auteur.nom}</strong></td>
                                        <td>${auteur.prenom}</td>
                                        <td>
                                            <span
                                                class="badge ${auteur.genre == 'Feminin' ? 'badge-feminin' : 'badge-masculin'}">
                                                ${auteur.genre == 'Feminin' ? 'Féminin' : 'Masculin'}
                                            </span>
                                        </td>
                                        <c:if test="${sessionScope.user.role == 'Admin'}">
                                            <td>
                                                <div style="display: flex; gap: 0.5rem;">
                                                    <a href="AuteurServlet?action=edit&matricule=${auteur.matricule}"
                                                        class="btn"
                                                        style="background: #f1f5f9; color: var(--text-color); font-size: 0.75rem; padding: 0.35rem 0.75rem;">
                                                        <fmt:message key="common.edit" />
                                                    </a>
                                                    <a href="AuteurServlet?action=delete&matricule=${auteur.matricule}"
                                                        onclick="return confirm('${confirmMsg}')" class="btn btn-danger"
                                                        style="padding: 0.35rem 0.75rem; font-size: 0.75rem;">
                                                        <fmt:message key="common.delete" />
                                                    </a>
                                                </div>
                                            </td>
                                        </c:if>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty auteurs}">
                                    <tr>
                                        <td colspan="${sessionScope.user.role == 'Admin' ? 5 : 4}" class="text-center"
                                            style="padding: 3rem; color: var(--secondary-color);">
                                            <fmt:message key="authors.no_authors" />
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </body>

            </html>