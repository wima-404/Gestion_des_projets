package com.constructionxpert.servlets;

import com.constructionxpert.dao.RessourceDAO;
import com.constructionxpert.dao.TacheDAO;
import com.constructionxpert.dao.TacheRessourceDAO;
import com.constructionxpert.models.Ressource;
import com.constructionxpert.models.Tache;
import com.constructionxpert.models.TacheRessource;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/ressources/*")
public class RessourceServlet extends HttpServlet {

    private RessourceDAO ressourceDAO;
    private TacheDAO tacheDAO;
    private TacheRessourceDAO tacheRessourceDAO;

    @Override
    public void init() throws ServletException {
        ressourceDAO = new RessourceDAO();
        tacheDAO = new TacheDAO();
        tacheRessourceDAO = new TacheRessourceDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            listRessources(req, resp);
        } else if (pathInfo.equals("/new")) {
            req.getRequestDispatcher("/WEB-INF/views/ressource-form.jsp").forward(req, resp);
        } else if (pathInfo.equals("/edit")) {
            int id = Integer.parseInt(req.getParameter("id"));
            Ressource ressource = ressourceDAO.getRessourceById(id);
            req.setAttribute("ressource", ressource);
            req.getRequestDispatcher("/WEB-INF/views/ressource-form.jsp").forward(req, resp);
        } else if (pathInfo.equals("/delete")) {
            int id = Integer.parseInt(req.getParameter("id"));
            ressourceDAO.deleteRessource(id);
            resp.sendRedirect(req.getContextPath() + "/ressources");
        } else if (pathInfo.equals("/affecter")) {
            List<Tache> taches = tacheDAO.getAllTaches();
            List<Ressource> ressources = ressourceDAO.getAllRessources();
            req.setAttribute("taches", taches);
            req.setAttribute("ressources", ressources);
            
            String tacheIdStr = req.getParameter("tacheId");
            if (tacheIdStr != null && !tacheIdStr.isEmpty()) {
                int tacheId = Integer.parseInt(tacheIdStr);
                List<TacheRessource> affectations = tacheRessourceDAO.getRessourcesByTache(tacheId);
                req.setAttribute("affectations", affectations);
                req.setAttribute("selectedTacheId", tacheId);
            }
            req.getRequestDispatcher("/WEB-INF/views/affectation.jsp").forward(req, resp);
        } else if (pathInfo.equals("/delete-affectation")) {
            int id = Integer.parseInt(req.getParameter("id"));
            String tacheId = req.getParameter("tacheId");
            tacheRessourceDAO.supprimerAffectation(id);
            resp.sendRedirect(req.getContextPath() + "/ressources/affecter?tacheId=" + tacheId);
        } else {
            listRessources(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        
        if (pathInfo != null && pathInfo.equals("/affecter")) {
            int tacheId = Integer.parseInt(req.getParameter("tacheId"));
            int ressourceId = Integer.parseInt(req.getParameter("ressourceId"));
            int quantite = Integer.parseInt(req.getParameter("quantite"));
            
            TacheRessource tr = new TacheRessource(0, tacheId, ressourceId, quantite);
            tacheRessourceDAO.affecterRessource(tr);
            
            resp.sendRedirect(req.getContextPath() + "/ressources/affecter?tacheId=" + tacheId);
            return;
        }

        String idStr = req.getParameter("id");
        String nom = req.getParameter("nom");
        String type = req.getParameter("type");
        int quantite = Integer.parseInt(req.getParameter("quantite"));

        if (idStr == null || idStr.isEmpty()) {
            Ressource ressource = new Ressource(0, nom, type, quantite);
            ressourceDAO.addRessource(ressource);
        } else {
            int id = Integer.parseInt(idStr);
            Ressource ressource = new Ressource(id, nom, type, quantite);
            ressourceDAO.updateRessource(ressource);
        }

        resp.sendRedirect(req.getContextPath() + "/ressources");
    }

    private void listRessources(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Ressource> ressources = ressourceDAO.getAllRessources();
        req.setAttribute("ressources", ressources);
        req.getRequestDispatcher("/WEB-INF/views/ressources.jsp").forward(req, resp);
    }
}
