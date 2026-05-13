<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>Gestion des Ressources</h2>
    <a href="${pageContext.request.contextPath}/ressources/new" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Nouvelle Ressource</a>
</div>

<div class="card">
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Nom</th>
                        <th>Type</th>
                        <th>Quantité Disponible</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="ressource" items="${ressources}">
                        <tr>
                            <td>${ressource.id}</td>
                            <td><strong>${ressource.nom}</strong></td>
                            <td>${ressource.type}</td>
                            <td><span class="badge bg-info text-dark">${ressource.quantite}</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/ressources/edit?id=${ressource.id}" class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i></a>
                                <a href="${pageContext.request.contextPath}/ressources/delete?id=${ressource.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette ressource ?');"><i class="bi bi-trash"></i></a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty ressources}">
                        <tr>
                            <td colspan="5" class="text-center text-muted py-4">Aucune ressource trouvée.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />
