<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/WEB-INF/views/includes/header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>Tableau de Bord</h2>
</div>

<div class="row">
    <div class="col-md-4 mb-4">
        <div class="card text-white bg-primary h-100">
            <div class="card-body d-flex flex-column align-items-center justify-content-center">
                <i class="bi bi-building display-4 mb-3"></i>
                <h5 class="card-title">Projets</h5>
                <h2 class="display-5 fw-bold">${totalProjets}</h2>
                <a href="${pageContext.request.contextPath}/projets" class="text-white text-decoration-none mt-2">Gérer les projets <i class="bi bi-arrow-right-circle"></i></a>
            </div>
        </div>
    </div>
    
    <div class="col-md-4 mb-4">
        <div class="card text-white bg-success h-100">
            <div class="card-body d-flex flex-column align-items-center justify-content-center">
                <i class="bi bi-list-task display-4 mb-3"></i>
                <h5 class="card-title">Tâches</h5>
                <h2 class="display-5 fw-bold">${totalTaches}</h2>
                <a href="${pageContext.request.contextPath}/taches" class="text-white text-decoration-none mt-2">Gérer les tâches <i class="bi bi-arrow-right-circle"></i></a>
            </div>
        </div>
    </div>
    
    <div class="col-md-4 mb-4">
        <div class="card text-white bg-warning h-100">
            <div class="card-body d-flex flex-column align-items-center justify-content-center">
                <i class="bi bi-tools display-4 mb-3 text-dark"></i>
                <h5 class="card-title text-dark">Ressources</h5>
                <h2 class="display-5 fw-bold text-dark">${totalRessources}</h2>
                <a href="${pageContext.request.contextPath}/ressources" class="text-dark text-decoration-none mt-2">Gérer les ressources <i class="bi bi-arrow-right-circle"></i></a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp" />
