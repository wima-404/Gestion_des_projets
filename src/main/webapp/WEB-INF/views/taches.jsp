<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="page-title-overlay" style="flex: 0 0 auto; padding: 20px;">
    <h1 class="page-title">TACHES</h1>
</div>

<div class="d-flex justify-content-start mb-4">
    <a href="${pageContext.request.contextPath}/taches/new" class="btn-pink">Ajouter une tache</a>
</div>

<div class="content-card">
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Projet Associé</th>
                        <th>Description</th>
                        <th>Date Début</th>
                        <th>Date Fin</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="tache" items="${taches}">
                        <tr>
                            <td>${tache.id}</td>
                            <td><span class="badge bg-secondary">${tache.projet.nom}</span></td>
                            <td>${tache.description}</td>
                            <td><fmt:formatDate value="${tache.dateDebut}" pattern="dd/MM/yyyy" /></td>
                            <td><fmt:formatDate value="${tache.dateFin}" pattern="dd/MM/yyyy" /></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/taches/edit?id=${tache.id}" class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i></a>
                                <a href="${pageContext.request.contextPath}/taches/delete?id=${tache.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette tâche ?');"><i class="bi bi-trash"></i></a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty taches}">
                        <tr>
                            <td colspan="6" class="text-center text-muted py-4">Aucune tâche trouvée.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />
