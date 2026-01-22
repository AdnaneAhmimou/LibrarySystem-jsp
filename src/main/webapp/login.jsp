<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <c:if test="${not empty param.lang}">
                <fmt:setLocale value="${param.lang}" scope="session" />
            </c:if>
            <fmt:setBundle basename="messages" />
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Connexion</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            </head>

            <body>
                <div class="auth-container">
                    <div class="card auth-card">
                        <h1 class="text-center mb-4">Connexion</h1>

                        <% if (request.getAttribute("error") !=null) { %>
                            <div class="alert alert-error">
                                <%= request.getAttribute("error") %>
                            </div>
                            <% } %>

                                <form action="LoginServlet" method="post">
                                    <div class="form-group">
                                        <label>Email</label>
                                        <input type="email" name="login" required placeholder="votre@email.com">
                                    </div>

                                    <div class="form-group">
                                        <label>Mot de passe</label>
                                        <input type="password" name="password" required placeholder="••••••••">
                                    </div>

                                    <button type="submit" class="btn btn-primary btn-block mt-4">Se connecter</button>
                                </form>

                                <div class="mt-4 text-center">
                                    <p class="text-muted" style="font-size: 0.875rem; color: var(--text-muted);">
                                        <strong>Comptes de test:</strong><br>
                                        Admin: admin@test.com / admin123<br>
                                        Visiteur: visiteur@test.com / visiteur123
                                    </p>
                                </div>
                    </div>
                </div>
            </body>

            </html>