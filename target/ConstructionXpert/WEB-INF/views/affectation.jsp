<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>Affectation des Ressources</h2>
</div>

<div class="row">
    <div class="col-md-5">
        <div class="card mb-4">
            <div class="card-header bg-primary text-white">
                <h5 class="card-title mb-0">Nouvelle Affectation</h5>
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/ressources/affecter" method="get" class="mb-4">
                    <label class="form-label fw-bold">1. Sélectionnez une tâche pour voir ses ressources :</label>
                    <div class="input-group">
                        <select class="form-select" name="tacheId" onchange="this.form.submit()">
                            <option value="">Choisir une tâche...</option>
                            <c:forEach var="tache" items="${taches}">
                                <option value="${tache.id}" ${selectedTacheId == tache.id ? 'selected' : ''}>
                                    ${tache.projet.nom} - ${tache.description}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </form>

                <c:if test="${not empty selectedTacheId}">
                    <hr>
                    <form action="${pageContext.request.contextPath}/ressources/affecter" method="post">
                        <input type="hidden" name="tacheId" value="${selectedTacheId}">
                        
                        <div class="mb-3 mt-3">
                            <label class="form-label fw-bold">2. Sélectionnez la ressource à affecter :</label>
                            <select class="form-select" name="ressourceId" required>
                                <option value="">Choisir une ressource...</option>
                                <c:forEach var="ressource" items="${ressources}">
                                    <option value="${ressource.id}">${ressource.nom} (${ressource.type} - Dispo: ${ressource.quantite})</option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">3. Quantité à affecter :</label>
                            <input type="number" class="form-control" name="quantite" value="1" min="1" required>
                        </div>
                        
                        <button type="submit" class="btn btn-success w-100"><i class="bi bi-plus-circle"></i> Affecter</button>
                    </form>
                </c:if>
            </div>
        </div>
    </div>
    
    <div class="col-md-7">
        <c:if test="${not empty selectedTacheId}">
            <div class="card">
                <div class="card-header bg-secondary text-white">
                    <h5 class="card-title mb-0">Ressources affectées à cette tâche</h5>
                </div>
                <div class="card-body p-0">
                    <table class="table table-striped table-hover mb-0">
                        <thead>
                            <tr>
                                <th>Ressource</th>
                                <th>Type</th>
                                <th>Quantité</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="affectation" items="${affectations}">
                                <tr>
                                    <td>${affectation.ressource.nom}</td>
                                    <td>${affectation.ressource.type}</td>
                                    <td><span class="badge bg-warning text-dark">${affectation.quantite}</span></td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/ressources/delete-affectation?id=${affectation.id}&tacheId=${selectedTacheId}" 
                                           class="btn btn-sm btn-outline-danger" 
                                           onclick="return confirm('Retirer cette ressource ?');">
                                            <i class="bi bi-x-circle"></i> Retirer
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty affectations}">
                                <tr>
                                    <td colspan="4" class="text-center py-3 text-muted">Aucune ressource affectée pour le moment.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:if>
        
        <c:if test="${empty selectedTacheId}">
            <div class="alert alert-info d-flex align-items-center" role="alert">
                <i class="bi bi-info-circle-fill me-2 fs-4"></i>
                <div>
                    Veuillez sélectionner une tâche à gauche pour gérer ses ressources.
                </div>
            </div>
        </c:if>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />
