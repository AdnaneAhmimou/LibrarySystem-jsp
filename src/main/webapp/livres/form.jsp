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
                <title>${livre != null ? 'Modifier' : 'Ajouter'}
                    <fmt:message key="menu.books" />
                </title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            </head>

            <body>
                <jsp:include page="../navbar.jsp" />

                <div class="container">
                    <div class="card" style="max-width: 800px; margin: 0 auto;">
                        <div class="flex-between mb-4">
                            <h2>${livre != null ? 'Modifier' : 'Ajouter'}
                                <fmt:message key="menu.books" />
                            </h2>
                            <a href="LivreServlet?action=list" class="btn"
                                style="background: var(--background-color);">Retour</a>
                        </div>

                        <form action="LivreServlet" method="post">
                            <input type="hidden" name="action" value="${livre != null ? 'update' : 'insert'}">

                            <c:if test="${livre != null}">
                                <input type="hidden" name="isbn" value="${livre.isbn}">
                            </c:if>

                            <div class="form-group">
                                <label>
                                    <fmt:message key="books.table.title" />
                                </label>
                                <input type="text" name="titre" value="${livre.titre}" required
                                    placeholder='<fmt:message key="books.table.title" />'>
                            </div>

                            <div class="form-group">
                                <label>
                                    <fmt:message key="books.table.description" />
                                </label>
                                <textarea name="description" rows="5" class="form-control"
                                    style="width: 100%; padding: 0.5rem; border: 1px solid var(--border-color); border-radius: var(--radius-md); font-family: inherit;">${livre.description}</textarea>
                            </div>

                            <div class="form-group">
                                <label>
                                    <fmt:message key="books.table.date" />
                                </label>
                                <input type="date" name="dateEdition"
                                    value="<fmt:formatDate value='${livre.dateEdition}' pattern='yyyy-MM-dd'/>"
                                    required>
                            </div>

                            <div class="form-group">
                                <label>
                                    <fmt:message key="books.table.publisher" />
                                </label>
                                <select name="editeur" required>
                                    <option value="">--
                                        <fmt:message key="books.table.publisher" /> --
                                    </option>
                                    <option value="ENI" ${livre.editeur=='ENI' ? 'selected' : '' }>ENI</option>
                                    <option value="DUNOD" ${livre.editeur=='DUNOD' ? 'selected' : '' }>DUNOD</option>
                                    <option value="FIRST" ${livre.editeur=='FIRST' ? 'selected' : '' }>FIRST</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label>
                                    <fmt:message key="books.table.author" />
                                </label>
                                <select name="matricule" required>
                                    <option value="">--
                                        <fmt:message key="books.table.author" /> --
                                    </option>
                                    <c:forEach var="auteur" items="${auteurs}">
                                        <option value="${auteur.matricule}" ${livre.matricule==auteur.matricule
                                            ? 'selected' : '' }>
                                            ${auteur.prenom} ${auteur.nom}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="mt-4" style="display: flex; gap: 1rem;">
                                <input type="submit" value="${livre != null ? 'Modifier' : 'Ajouter'}"
                                    class="btn btn-primary">
                                <a href="LivreServlet?action=list" class="btn"
                                    style="background: var(--background-color);">Annuler</a>
                            </div>
                        </form>
                    </div>
                </div>
            </body>

            </html>