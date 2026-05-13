package com.constructionxpert.dao;

import com.constructionxpert.config.DBConnection;
import com.constructionxpert.models.Ressource;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RessourceDAO {

    public void addRessource(Ressource ressource) {
        String query = "INSERT INTO ressource (nom, type, quantite) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, ressource.getNom());
            ps.setString(2, ressource.getType());
            ps.setInt(3, ressource.getQuantite());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Ressource> getAllRessources() {
        List<Ressource> ressources = new ArrayList<>();
        String query = "SELECT * FROM ressource";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            while (rs.next()) {
                Ressource ressource = new Ressource(
                    rs.getInt("id"),
                    rs.getString("nom"),
                    rs.getString("type"),
                    rs.getInt("quantite")
                );
                ressources.add(ressource);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return ressources;
    }

    public Ressource getRessourceById(int id) {
        Ressource ressource = null;
        String query = "SELECT * FROM ressource WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ressource = new Ressource(
                        rs.getInt("id"),
                        rs.getString("nom"),
                        rs.getString("type"),
                        rs.getInt("quantite")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return ressource;
    }

    public void updateRessource(Ressource ressource) {
        String query = "UPDATE ressource SET nom=?, type=?, quantite=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, ressource.getNom());
            ps.setString(2, ressource.getType());
            ps.setInt(3, ressource.getQuantite());
            ps.setInt(4, ressource.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteRessource(int id) {
        String query = "DELETE FROM ressource WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
