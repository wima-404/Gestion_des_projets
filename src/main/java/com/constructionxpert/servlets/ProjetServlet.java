package com.constructionxpert.servlets;

import com.constructionxpert.dao.ProjetDAO;
import com.constructionxpert.models.Projet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/projets/*")
public class ProjetServlet extends HttpServlet {

    private ProjetDAO projetDAO;

    @Override
    public void init() throws ServletException {
        projetDAO = new ProjetDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            listProjets(req, resp);
        } else if (pathInfo.equals("/new")) {
            req.getRequestDispatcher("/WEB-INF/views/projet-form.jsp").forward(req, resp);
        } else if (pathInfo.equals("/edit")) {
            int id = Integer.parseInt(req.getParameter("id"));
            Projet projet = projetDAO.getProjetById(id);
            req.setAttribute("projet", projet);
            req.getRequestDispatcher("/WEB-INF/views/projet-form.jsp").forward(req, resp);
        } else if (pathInfo.equals("/delete")) {
            int id = Integer.parseInt(req.getParameter("id"));
            projetDAO.deleteProjet(id);
            resp.sendRedirect(req.getContextPath() + "/projets");
        } else {
            listProjets(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        String nom = req.getParameter("nom");
        String description = req.getParameter("description");
        String dateDebutStr = req.getParameter("dateDebut");
        String dateFinStr = req.getParameter("dateFin");
        String budgetStr = req.getParameter("budget");

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date dateDebut = null;
        Date dateFin = null;
        try {
            if (dateDebutStr != null && !dateDebutStr.isEmpty()) dateDebut = sdf.parse(dateDebutStr);
            if (dateFinStr != null && !dateFinStr.isEmpty()) dateFin = sdf.parse(dateFinStr);
        } catch (ParseException e) {
            e.printStackTrace();
        }

        Double budget = null;
        if (budgetStr != null && !budgetStr.isEmpty()) {
            budget = Double.parseDouble(budgetStr);
        }

        if (idStr == null || idStr.isEmpty()) {
            Projet projet = new Projet(0, nom, description, dateDebut, dateFin, budget);
            projetDAO.addProjet(projet);
        } else {
            int id = Integer.parseInt(idStr);
            Projet projet = new Projet(id, nom, description, dateDebut, dateFin, budget);
            projetDAO.updateProjet(projet);
        }

        resp.sendRedirect(req.getContextPath() + "/projets");
    }

    private void listProjets(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Projet> projets = projetDAO.getAllProjets();
        req.setAttribute("projets", projets);
        req.getRequestDispatcher("/WEB-INF/views/projets.jsp").forward(req, resp);
    }
}
