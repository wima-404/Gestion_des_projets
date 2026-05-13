package com.constructionxpert.servlets;

import com.constructionxpert.dao.ProjetDAO;
import com.constructionxpert.dao.TacheDAO;
import com.constructionxpert.models.Projet;
import com.constructionxpert.models.Tache;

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

@WebServlet("/taches/*")
public class TacheServlet extends HttpServlet {

    private TacheDAO tacheDAO;
    private ProjetDAO projetDAO;

    @Override
    public void init() throws ServletException {
        tacheDAO = new TacheDAO();
        projetDAO = new ProjetDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            listTaches(req, resp);
        } else if (pathInfo.equals("/new")) {
            List<Projet> projets = projetDAO.getAllProjets();
            req.setAttribute("projets", projets);
            req.getRequestDispatcher("/WEB-INF/views/tache-form.jsp").forward(req, resp);
        } else if (pathInfo.equals("/edit")) {
            int id = Integer.parseInt(req.getParameter("id"));
            Tache tache = tacheDAO.getTacheById(id);
            List<Projet> projets = projetDAO.getAllProjets();
            req.setAttribute("tache", tache);
            req.setAttribute("projets", projets);
            req.getRequestDispatcher("/WEB-INF/views/tache-form.jsp").forward(req, resp);
        } else if (pathInfo.equals("/delete")) {
            int id = Integer.parseInt(req.getParameter("id"));
            tacheDAO.deleteTache(id);
            resp.sendRedirect(req.getContextPath() + "/taches");
        } else {
            listTaches(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        int projectId = Integer.parseInt(req.getParameter("projectId"));
        String description = req.getParameter("description");
        String dateDebutStr = req.getParameter("dateDebut");
        String dateFinStr = req.getParameter("dateFin");

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date dateDebut = null;
        Date dateFin = null;
        try {
            if (dateDebutStr != null && !dateDebutStr.isEmpty()) dateDebut = sdf.parse(dateDebutStr);
            if (dateFinStr != null && !dateFinStr.isEmpty()) dateFin = sdf.parse(dateFinStr);
        } catch (ParseException e) {
            e.printStackTrace();
        }

        if (idStr == null || idStr.isEmpty()) {
            Tache tache = new Tache(0, projectId, description, dateDebut, dateFin);
            tacheDAO.addTache(tache);
        } else {
            int id = Integer.parseInt(idStr);
            Tache tache = new Tache(id, projectId, description, dateDebut, dateFin);
            tacheDAO.updateTache(tache);
        }

        resp.sendRedirect(req.getContextPath() + "/taches");
    }

    private void listTaches(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Tache> taches = tacheDAO.getAllTaches();
        req.setAttribute("taches", taches);
        req.getRequestDispatcher("/WEB-INF/views/taches.jsp").forward(req, resp);
    }
}
