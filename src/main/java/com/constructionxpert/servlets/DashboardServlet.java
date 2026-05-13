package com.constructionxpert.servlets;

import com.constructionxpert.dao.ProjetDAO;
import com.constructionxpert.dao.TacheDAO;
import com.constructionxpert.dao.RessourceDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/dashboard", ""})
public class DashboardServlet extends HttpServlet {

    private ProjetDAO projetDAO;
    private TacheDAO tacheDAO;
    private RessourceDAO ressourceDAO;

    @Override
    public void init() throws ServletException {
        projetDAO = new ProjetDAO();
        tacheDAO = new TacheDAO();
        ressourceDAO = new RessourceDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("".equals(path) || "/".equals(path)) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        // Fetch some stats for the dashboard
        int totalProjets = projetDAO.getAllProjets().size();
        int totalTaches = tacheDAO.getAllTaches().size();
        int totalRessources = ressourceDAO.getAllRessources().size();

        req.setAttribute("totalProjets", totalProjets);
        req.setAttribute("totalTaches", totalTaches);
        req.setAttribute("totalRessources", totalRessources);

        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, resp);
    }
}
