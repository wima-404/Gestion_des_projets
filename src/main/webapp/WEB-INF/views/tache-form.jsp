<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>${empty tache ? 'Nouvelle Tâche' : 'Modifier la Tâche'}</h2>
    <a href="${pageContext.request.contextPath}/taches" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Retour</a>
</div>

<div class="card">
    <div class="card-body">
        <form action="${pageContext.request.contextPath}/taches" method="post">
            <input type="hidden" name="id" value="${tache.id}">
            
            <div class="mb-3">
                <label for="projectId" class="form-label">Projet Associé *</label>
                <select class="form-select" id="projectId" name="projectId" required>
                    <option value="">Sélectionnez un projet...</option>
                    <c:forEach var="projet" items="${projets}">
                        <option value="${projet.id}" ${tache.projectId == projet.id ? 'selected' : ''}>${projet.nom}</option>
                    </c:forEach>
                </select>
            </div>
            
            <div class="mb-3">
                <label for="description" class="form-label">Description *</label>
                <textarea class="form-control" id="description" name="description" rows="3" required>${tache.description}</textarea>
            </div>
            
            <div class="row mb-4">
                <div class="col-md-6">
                    <label for="dateDebut" class="form-label">Date de début</label>
                    <input type="date" class="form-control" id="dateDebut" name="dateDebut" value="${tache.dateDebut}">
                </div>
                <div class="col-md-6">
                    <label for="dateFin" class="form-label">Date de fin</label>
                    <input type="date" class="form-control" id="dateFin" name="dateFin" value="${tache.dateFin}">
                </div>
            </div>
            
            <button type="submit" class="btn btn-primary"><i class="bi bi-save"></i> Enregistrer</button>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />
