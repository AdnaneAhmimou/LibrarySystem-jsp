<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

            <c:if test="${not empty param.lang}">
                <fmt:setLocale value="${param.lang}" scope="session" />
            </c:if>
            <fmt:setBundle basename="messages" />

            <nav class="navbar">
                <div class="container">
                    <a href="${pageContext.request.contextPath}/LivreServlet?action=list" class="nav-brand">
                        <fmt:message key="app.title" />
                    </a>
                    <div class="nav-links">
                        <a href="${pageContext.request.contextPath}/LivreServlet?action=list">
                            <fmt:message key="menu.books" />
                        </a>
                        <a href="${pageContext.request.contextPath}/AuteurServlet?action=list">
                            <fmt:message key="menu.authors" />
                        </a>

                        <div
                            style="display: flex; align-items: center; gap: 1rem; margin-left: 1rem; padding-left: 1rem; border-left: 1px solid var(--border-color);">
                            <span style="font-size: 0.875rem; color: var(--secondary-color);">
                                ${sessionScope.user.login} <span
                                    style="font-size: 0.75rem; opacity: 0.8;">(${sessionScope.user.role})</span>
                            </span>
                            <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-danger"
                                style="padding: 0.25rem 0.5rem; font-size: 0.75rem;">
                                <fmt:message key="menu.logout" />
                            </a>
                            <div style="font-size: 0.75rem; display: flex; gap: 0.5rem;">
                                <a href="?lang=fr"
                                    class="${pageContext.response.locale.language == 'fr' ? 'text-primary' : 'text-muted'}">FR</a>
                                <a href="?lang=en"
                                    class="${pageContext.response.locale.language == 'en' || empty pageContext.response.locale.language ? 'text-primary' : 'text-muted'}">EN</a>
                            </div>
                        </div>
                    </div>
                </div>
            </nav>