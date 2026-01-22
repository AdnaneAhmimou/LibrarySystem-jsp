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
                <title>${auteur != null ? 'Modifier' : 'Ajouter'}
                    <fmt:message key="menu.authors" />
                </title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            </head>

            <body>
                <jsp:include page="../navbar.jsp" />

                <div class="container">
                    <div class="card" style="max-width: 600px; margin: 0 auto;">
                        <div class="flex-between mb-4">
                            <h2>${auteur != null ? 'Modifier' : 'Ajouter'}
                                <fmt:message key="menu.authors" />
                            </h2>
                            <a href="AuteurServlet?action=list" class="btn"
                                style="background: var(--background-color);">Retour</a>
                        </div>

                        <form action="AuteurServlet" method="post">
                            <input type="hidden" name="action" value="${auteur != null ? 'update' : 'insert'}">

                            <c:if test="${auteur != null}">
                                <input type="hidden" name="matricule" value="${auteur.matricule}">
                            </c:if>

                            <div class="form-group">
                                <label>
                                    <fmt:message key="authors.table.lastname" />
                                </label>
                                <input type="text" name="nom" value="${auteur.nom}" required
                                    placeholder='<fmt:message key="authors.table.lastname" />'>
                            </div>

                            <div class="form-group">
                                <label>
                                    <fmt:message key="authors.table.firstname" />
                                </label>
                                <input type="text" name="prenom" value="${auteur.prenom}" required
                                    placeholder='<fmt:message key="authors.table.firstname" />'>
                            </div>

                            <div class="form-group">
                                <label>
                                    <fmt:message key="authors.table.gender" />
                                </label>
                                <select name="genre" required>
                                    <option value="">--
                                        <fmt:message key="authors.table.gender" /> --
                                    </option>
                                    <option value="Masculin" ${auteur.genre=='Masculin' ? 'selected' : '' }>
                                        <fmt:message key="common.male" />
                                    </option>
                                    <option value="Feminin" ${auteur.genre=='Feminin' ? 'selected' : '' }>
                                        <fmt:message key="common.female" />
                                    </option>
                                </select>
                            </div>

                            <div class="mt-4" style="display: flex; gap: 1rem;">
                                <input type="submit" value="${auteur != null ? 'Modifier' : 'Ajouter'}"
                                    class="btn btn-primary">
                                <a href="AuteurServlet?action=list" class="btn"
                                    style="background: var(--background-color);">Annuler</a>
                            </div>
                        </form>
                    </div>
                </div>
            </body>

            </html>