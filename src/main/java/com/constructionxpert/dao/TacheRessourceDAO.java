package com.constructionxpert.dao;

import com.constructionxpert.config.DBConnection;
import com.constructionxpert.models.Ressource;
import com.constructionxpert.models.Tache;
import com.constructionxpert.models.TacheRessource;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TacheRessourceDAO {

    public void affecterRessource(TacheRessource tr) {
        String query = "INSERT INTO tache_ressource (tache_id, ressource_id, quantite) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, tr.getTacheId());
            ps.setInt(2, tr.getRessourceId());
            ps.setInt(3, tr.getQuantite());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<TacheRessource> getRessourcesByTache(int tacheId) {
        List<TacheRessource> list = new ArrayList<>();
        String query = "SELECT tr.*, r.nom as r_nom, r.type as r_type, t.description as t_desc " +
                       "FROM tache_ressource tr " +
                       "JOIN ressource r ON tr.ressource_id = r.id " +
                       "JOIN tache t ON tr.tache_id = t.id " +
                       "WHERE tr.tache_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, tacheId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    TacheRessource tr = new TacheRessource(
                        rs.getInt("id"),
                        rs.getInt("tache_id"),
                        rs.getInt("ressource_id"),
                        rs.getInt("quantite")
                    );
                    Ressource ressource = new Ressource();
                    ressource.setId(rs.getInt("ressource_id"));
                    ressource.setNom(rs.getString("r_nom"));
                    ressource.setType(rs.getString("r_type"));
                    tr.setRessource(ressource);

                    Tache tache = new Tache();
                    tache.setId(rs.getInt("tache_id"));
                    tache.setDescription(rs.getString("t_desc"));
                    tr.setTache(tache);

                    list.add(tr);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void supprimerAffectation(int id) {
        String query = "DELETE FROM tache_ressource WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
