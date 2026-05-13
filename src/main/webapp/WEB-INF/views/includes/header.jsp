<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ConstructionXpert</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body, html {
            height: 100%;
            margin: 0;
            font-family: 'Inter', sans-serif;
        }
        .global-bg {
            background-image: linear-gradient(rgba(0, 0, 0, 0.3), rgba(0, 0, 0, 0.55)), url('https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?q=80&w=2075&auto=format&fit=crop');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .custom-navbar {
            padding: 20px 50px;
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(8px);
            border-bottom: 2px solid #000;
            z-index: 1000;
        }
        .navbar-brand {
            font-weight: 900;
            font-size: 1.8rem;
            color: #000 !important;
            display: flex;
            align-items: center;
            text-shadow: none;
            letter-spacing: 1px;
        }
        .navbar-brand img {
            height: 50px;
            margin-right: 15px;
        }
        .nav-link {
            color: #000 !important;
            font-weight: 700;
            font-size: 1.1rem;
            margin-left: 25px;
            text-shadow: none;
            transition: color 0.2s, border-bottom 0.2s;
            border-bottom: 2px solid transparent;
            padding-bottom: 3px;
        }
        .nav-link:hover {
            color: #555 !important;
            border-bottom: 2px solid #000;
        }
        .page-title-overlay {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            color: white;
            padding: 50px;
        }
        .page-title {
            font-size: 4.5rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 3px;
            text-shadow: 3px 3px 6px rgba(0,0,0,0.6);
            margin-bottom: 20px;
        }
        .btn-pink {
            background-color: #000;
            color: #fff;
            padding: 12px 40px;
            font-size: 1.2rem;
            font-weight: 700;
            border: 2px solid #000;
            border-radius: 4px;
            text-decoration: none;
            box-shadow: 4px 4px 0px rgba(255,255,255,0.4);
            transition: all 0.25s ease;
            letter-spacing: 1px;
        }
        .btn-pink:hover {
            background-color: #fff;
            color: #000;
            transform: translateY(-3px);
            box-shadow: 6px 6px 0px rgba(0,0,0,0.5);
        }
        /* Style pour les cartes de contenu par dessus l'image */
        .content-card {
            background-color: rgba(255, 255, 255, 0.97);
            border-radius: 4px;
            border-left: 4px solid #000;
            padding: 30px;
            margin-bottom: 50px;
            box-shadow: 8px 8px 0px rgba(0,0,0,0.3);
        }
        .table thead th {
            background-color: #000;
            color: #fff;
            border-color: #333;
        }
        .btn-outline-primary {
            color: #000;
            border-color: #000;
        }
        .btn-outline-primary:hover {
            background-color: #000;
            border-color: #000;
            color: #fff;
        }
        .btn-outline-danger {
            color: #555;
            border-color: #555;
        }
        .btn-outline-danger:hover {
            background-color: #555;
            border-color: #555;
            color: #fff;
        }
        .badge.bg-secondary { background-color: #333 !important; }
        .badge.bg-info { background-color: #555 !important; color: #fff !important; }
        .badge.bg-warning { background-color: #888 !important; color: #fff !important; }
        .btn-primary {
            background-color: #000;
            border-color: #000;
        }
        .btn-primary:hover {
            background-color: #333;
            border-color: #333;
        }
        .card-header.bg-primary { background-color: #000 !important; }
        .card-header.bg-secondary { background-color: #444 !important; }
    </style>
</head>
<body>

<div class="global-bg">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg custom-navbar">
        <div class="container-fluid">
            <!-- Utilisation d'une icône Bootstrap pour simuler le logo si l'image n'est pas présente -->
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">
                <i class="bi bi-house-gear-fill me-2" style="font-size: 2.5rem; color: #333;"></i>
                ConstructionXpert
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav align-items-center">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/">Accueil</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/projets">Projets</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/taches">Tâches</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/ressources">Ressources</a>
                    </li>
                    <li class="nav-item ms-4">
                        <a class="nav-link" style="background-color:#000; color:#fff !important; text-shadow:none; padding: 6px 18px; border-radius:3px; font-weight:700;" href="${pageContext.request.contextPath}/logout">Déconnexion</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    
    <!-- Ce container englobera le contenu de chaque page -->
    <div class="container mt-4" style="flex: 1; display: flex; flex-direction: column;">
