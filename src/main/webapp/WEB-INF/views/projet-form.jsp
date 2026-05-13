<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>${empty projet ? 'Nouveau Projet' : 'Modifier le Projet'}</h2>
    <a href="${pageContext.request.contextPath}/projets" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Retour</a>
</div>

<div class="card">
    <div class="card-body">
        <form action="${pageContext.request.contextPath}/projets" method="post">
            <input type="hidden" name="id" value="${projet.id}">
            
            <div class="row mb-3">
                <div class="col-md-6">
                    <label for="nom" class="form-label">Nom du projet *</label>
                    <input type="text" class="form-control" id="nom" name="nom" value="${projet.nom}" required>
                </div>
                <div class="col-md-6">
                    <label for="budget" class="form-label">Budget</label>
                    <div class="input-group">
                        <input type="number" step="0.01" class="form-control" id="budget" name="budget" value="${projet.budget}">
                        <span class="input-group-text">€</span>
                    </div>
                </div>
            </div>
            
            <div class="mb-3">
                <label for="description" class="form-label">Description</label>
                <textarea class="form-control" id="description" name="description" rows="3">${projet.description}</textarea>
            </div>
            
            <div class="row mb-4">
                <div class="col-md-6">
                    <label for="dateDebut" class="form-label">Date de début</label>
                    <input type="date" class="form-control" id="dateDebut" name="dateDebut" value="${projet.dateDebut}">
                </div>
                <div class="col-md-6">
                    <label for="dateFin" class="form-label">Date de fin</label>
                    <input type="date" class="form-control" id="dateFin" name="dateFin" value="${projet.dateFin}">
                </div>
            </div>
            
            <button type="submit" class="btn btn-primary"><i class="bi bi-save"></i> Enregistrer</button>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />
