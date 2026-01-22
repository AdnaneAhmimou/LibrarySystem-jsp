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
                <title>Liste des Livres</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            </head>

            <body>
                <jsp:include page="../navbar.jsp" />

                <div class="container">
                    <div class="flex-between mb-4">
                        <h1>
                            <fmt:message key="books.title" />
                        </h1>
                        <c:if test="${sessionScope.user.role == 'Admin'}">
                            <a href="LivreServlet?action=new" class="btn btn-primary">
                                <fmt:message key="books.add_new" />
                            </a>
                        </c:if>
                    </div>

                    <div class="card mb-4">
                        <form action="LivreServlet" method="get"
                            style="display: flex; gap: 1rem; align-items: flex-end;">
                            <input type="hidden" name="action" value="search">
                            <div style="flex: 1;">
                                <label>
                                    <fmt:message key="books.search_criteria" />
                                </label>
                                <select name="critere">
                                    <option value="titre">
                                        <fmt:message key="books.table.title" />
                                    </option>
                                    <option value="auteur">
                                        <fmt:message key="books.table.author" />
                                    </option>
                                    <option value="date">
                                        <fmt:message key="books.table.date" />
                                    </option>
                                </select>
                            </div>
                            <div style="flex: 2;">
                                <label>
                                    <fmt:message key="books.search_value" />
                                </label>
                                <input type="text" name="valeur" placeholder='<fmt:message key="books.search_value" />'>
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
                                        <fmt:message key="books.table.isbn" />
                                    </th>
                                    <th>
                                        <fmt:message key="books.table.title" />
                                    </th>
                                    <th>
                                        <fmt:message key="books.table.description" />
                                    </th>
                                    <th>
                                        <fmt:message key="books.table.date" />
                                    </th>
                                    <th>
                                        <fmt:message key="books.table.publisher" />
                                    </th>
                                    <th>
                                        <fmt:message key="books.table.author" />
                                    </th>
                                    <c:if test="${sessionScope.user.role == 'Admin'}">
                                        <th>
                                            <fmt:message key="books.table.actions" />
                                        </th>
                                    </c:if>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="livre" items="${livres}">
                                    <tr>
                                        <td>${livre.isbn}</td>
                                        <td><strong>${livre.titre}</strong></td>
                                        <td>
                                            <div
                                                style="display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; max-width: 300px;">
                                                ${livre.description}
                                            </div>
                                        </td>
                                        <td>
                                            <fmt:formatDate value="${livre.dateEdition}" pattern="dd/MM/yyyy" />
                                        </td>
                                        <td>
                                            <span class="badge"
                                                style="background: #f1f5f9; color: var(--secondary-color); font-weight: 600;">
                                                ${livre.editeur}
                                            </span>
                                        </td>
                                        <td>
                                            <c:if test="${livre.auteur != null}">
                                                ${livre.auteur.prenom} ${livre.auteur.nom}
                                            </c:if>
                                        </td>
                                        <c:if test="${sessionScope.user.role == 'Admin'}">
                                            <td>
                                                <div style="display: flex; gap: 0.5rem;">
                                                    <a href="LivreServlet?action=edit&isbn=${livre.isbn}" class="btn"
                                                        style="background: #f1f5f9; color: var(--text-color); font-size: 0.75rem; padding: 0.35rem 0.75rem;">
                                                        <fmt:message key="common.edit" />
                                                    </a>
                                                    <a href="LivreServlet?action=delete&isbn=${livre.isbn}"
                                                        onclick="return confirm('To delete?')" class="btn btn-danger"
                                                        style="padding: 0.35rem 0.75rem; font-size: 0.75rem;">
                                                        <fmt:message key="common.delete" />
                                                    </a>
                                                </div>
                                            </td>
                                        </c:if>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty livres}">
                                    <tr>
                                        <td colspan="${sessionScope.user.role == 'Admin' ? 7 : 6}" class="text-center"
                                            style="padding: 3rem; color: var(--secondary-color);">
                                            <fmt:message key="books.no_books" />
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </body>

            </html>