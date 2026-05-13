<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>Gestion des Projets</h2>
    <a href="${pageContext.request.contextPath}/projets/new" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Nouveau Projet</a>
</div>

<div class="card">
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Nom</th>
                        <th>Description</th>
                        <th>Date Début</th>
                        <th>Date Fin</th>
                        <th>Budget</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="projet" items="${projets}">
                        <tr>
                            <td>${projet.id}</td>
                            <td><strong>${projet.nom}</strong></td>
                            <td>${projet.description}</td>
                            <td><fmt:formatDate value="${projet.dateDebut}" pattern="dd/MM/yyyy" /></td>
                            <td><fmt:formatDate value="${projet.dateFin}" pattern="dd/MM/yyyy" /></td>
                            <td>
                                <c:if test="${not empty projet.budget}">
                                    <fmt:formatNumber value="${projet.budget}" type="currency" currencySymbol="€" />
                                </c:if>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/projets/edit?id=${projet.id}" class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i></a>
                                <a href="${pageContext.request.contextPath}/projets/delete?id=${projet.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce projet ?');"><i class="bi bi-trash"></i></a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty projets}">
                        <tr>
                            <td colspan="7" class="text-center text-muted py-4">Aucun projet trouvé.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />
