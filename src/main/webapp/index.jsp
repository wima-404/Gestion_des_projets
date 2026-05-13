<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ConstructionXpert - Accueil</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body, html {
            height: 100%;
            margin: 0;
            font-family: 'Inter', sans-serif;
        }
        .hero-section {
            background-image: linear-gradient(rgba(0, 0, 0, 0.3), rgba(0, 0, 0, 0.5)), url('https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?q=80&w=2075&auto=format&fit=crop');
            background-size: cover;
            background-position: center;
            height: 100vh;
            color: white;
            display: flex;
            flex-direction: column;
        }
        .navbar-brand {
            font-weight: 900;
            font-size: 1.5rem;
            color: black !important;
            display: flex;
            align-items: center;
            text-shadow: none;
            letter-spacing: 1px;
        }
        .navbar-brand i {
            font-size: 2rem;
            margin-right: 10px;
        }
        .nav-link {
            color: black !important;
            font-weight: 700;
            font-size: 1.1rem;
            margin-left: 20px;
            border-bottom: 2px solid transparent;
            padding-bottom: 3px;
            transition: all 0.2s;
        }
        .nav-link:hover {
            color: #555 !important;
            border-bottom: 2px solid #000;
        }
        .custom-navbar {
            background-color: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(8px);
            border-bottom: 2px solid #000;
            padding: 15px 50px;
        }
        .hero-content {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }
        .hero-title {
            font-size: 3.5rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 30px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
        }
        .btn-pink {
            background-color: #000;
            color: #fff;
            padding: 14px 45px;
            font-size: 1.5rem;
            font-weight: 700;
            border: 3px solid #000;
            border-radius: 4px;
            text-decoration: none;
            letter-spacing: 2px;
            box-shadow: 5px 5px 0px rgba(255,255,255,0.4);
            transition: all 0.25s ease;
        }
        .btn-pink:hover {
            background-color: #fff;
            color: #000;
            transform: translateY(-3px);
            box-shadow: 7px 7px 0px rgba(0,0,0,0.5);
        }
    </style>
</head>
<body>

<div class="hero-section">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg custom-navbar">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">
                <i class="bi bi-house-door-fill text-dark"></i>
                ConstructionXpert
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/">Accueil</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/projets">Projets</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">Contact</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="hero-content">
        <h1 class="hero-title">Gestion de projets de<br>construction efficace</h1>
        <a href="${pageContext.request.contextPath}/dashboard" class="btn-pink">Let's Go</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
