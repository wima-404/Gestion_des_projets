<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>${empty ressource ? 'Nouvelle Ressource' : 'Modifier la Ressource'}</h2>
    <a href="${pageContext.request.contextPath}/ressources" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Retour</a>
</div>

<div class="card">
    <div class="card-body">
        <form action="${pageContext.request.contextPath}/ressources" method="post">
            <input type="hidden" name="id" value="${ressource.id}">
            
            <div class="row mb-3">
                <div class="col-md-6">
                    <label for="nom" class="form-label">Nom de la ressource *</label>
                    <input type="text" class="form-control" id="nom" name="nom" value="${ressource.nom}" required>
                </div>
                <div class="col-md-6">
                    <label for="type" class="form-label">Type</label>
                    <input type="text" class="form-control" id="type" name="type" value="${ressource.type}" placeholder="Matériau, Équipement, Ouvrier...">
                </div>
            </div>
            
            <div class="mb-4">
                <label for="quantite" class="form-label">Quantité *</label>
                <input type="number" class="form-control" id="quantite" name="quantite" value="${empty ressource ? 1 : ressource.quantite}" min="0" required>
            </div>
            
            <button type="submit" class="btn btn-primary"><i class="bi bi-save"></i> Enregistrer</button>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />
