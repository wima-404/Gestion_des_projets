package com.constructionxpert.dao;

import com.constructionxpert.config.DBConnection;
import com.constructionxpert.models.Projet;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProjetDAO {

    public void addProjet(Projet projet) {
        String query = "INSERT INTO projet (nom, description, date_debut, date_fin, budget) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, projet.getNom());
            ps.setString(2, projet.getDescription());
            ps.setDate(3, projet.getDateDebut() != null ? new java.sql.Date(projet.getDateDebut().getTime()) : null);
            ps.setDate(4, projet.getDateFin() != null ? new java.sql.Date(projet.getDateFin().getTime()) : null);
            ps.setObject(5, projet.getBudget());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Projet> getAllProjets() {
        List<Projet> projets = new ArrayList<>();
        String query = "SELECT * FROM projet";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            while (rs.next()) {
                Projet projet = new Projet(
                    rs.getInt("id"),
                    rs.getString("nom"),
                    rs.getString("description"),
                    rs.getDate("date_debut"),
                    rs.getDate("date_fin"),
                    rs.getDouble("budget")
                );
                projets.add(projet);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return projets;
    }

    public Projet getProjetById(int id) {
        Projet projet = null;
        String query = "SELECT * FROM projet WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    projet = new Projet(
                        rs.getInt("id"),
                        rs.getString("nom"),
                        rs.getString("description"),
                        rs.getDate("date_debut"),
                        rs.getDate("date_fin"),
                        rs.getDouble("budget")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return projet;
    }

    public void updateProjet(Projet projet) {
        String query = "UPDATE projet SET nom=?, description=?, date_debut=?, date_fin=?, budget=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, projet.getNom());
            ps.setString(2, projet.getDescription());
            ps.setDate(3, projet.getDateDebut() != null ? new java.sql.Date(projet.getDateDebut().getTime()) : null);
            ps.setDate(4, projet.getDateFin() != null ? new java.sql.Date(projet.getDateFin().getTime()) : null);
            ps.setObject(5, projet.getBudget());
            ps.setInt(6, projet.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteProjet(int id) {
        String query = "DELETE FROM projet WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
