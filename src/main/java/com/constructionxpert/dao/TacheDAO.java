package com.constructionxpert.dao;

import com.constructionxpert.config.DBConnection;
import com.constructionxpert.models.Projet;
import com.constructionxpert.models.Tache;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TacheDAO {

    public void addTache(Tache tache) {
        String query = "INSERT INTO tache (project_id, description, date_debut, date_fin) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, tache.getProjectId());
            ps.setString(2, tache.getDescription());
            ps.setDate(3, tache.getDateDebut() != null ? new java.sql.Date(tache.getDateDebut().getTime()) : null);
            ps.setDate(4, tache.getDateFin() != null ? new java.sql.Date(tache.getDateFin().getTime()) : null);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Tache> getAllTaches() {
        List<Tache> taches = new ArrayList<>();
        String query = "SELECT t.*, p.nom as projet_nom FROM tache t JOIN projet p ON t.project_id = p.id";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            while (rs.next()) {
                Tache tache = new Tache(
                    rs.getInt("id"),
                    rs.getInt("project_id"),
                    rs.getString("description"),
                    rs.getDate("date_debut"),
                    rs.getDate("date_fin")
                );
                Projet projet = new Projet();
                projet.setNom(rs.getString("projet_nom"));
                tache.setProjet(projet);
                taches.add(tache);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return taches;
    }

    public List<Tache> getTachesByProjectId(int projectId) {
        List<Tache> taches = new ArrayList<>();
        String query = "SELECT * FROM tache WHERE project_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, projectId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Tache tache = new Tache(
                        rs.getInt("id"),
                        rs.getInt("project_id"),
                        rs.getString("description"),
                        rs.getDate("date_debut"),
                        rs.getDate("date_fin")
                    );
                    taches.add(tache);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return taches;
    }

    public Tache getTacheById(int id) {
        Tache tache = null;
        String query = "SELECT * FROM tache WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    tache = new Tache(
                        rs.getInt("id"),
                        rs.getInt("project_id"),
                        rs.getString("description"),
                        rs.getDate("date_debut"),
                        rs.getDate("date_fin")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tache;
    }

    public void updateTache(Tache tache) {
        String query = "UPDATE tache SET project_id=?, description=?, date_debut=?, date_fin=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, tache.getProjectId());
            ps.setString(2, tache.getDescription());
            ps.setDate(3, tache.getDateDebut() != null ? new java.sql.Date(tache.getDateDebut().getTime()) : null);
            ps.setDate(4, tache.getDateFin() != null ? new java.sql.Date(tache.getDateFin().getTime()) : null);
            ps.setInt(5, tache.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteTache(int id) {
        String query = "DELETE FROM tache WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
