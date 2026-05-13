package com.constructionxpert.models;

import java.util.Date;

public class Tache {
    private int id;
    private int projectId;
    private String description;
    private Date dateDebut;
    private Date dateFin;

    // Optional: Reference to parent project for easier display
    private Projet projet;

    public Tache() {}

    public Tache(int id, int projectId, String description, Date dateDebut, Date dateFin) {
        this.id = id;
        this.projectId = projectId;
        this.description = description;
        this.dateDebut = dateDebut;
        this.dateFin = dateFin;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getProjectId() { return projectId; }
    public void setProjectId(int projectId) { this.projectId = projectId; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public Date getDateDebut() { return dateDebut; }
    public void setDateDebut(Date dateDebut) { this.dateDebut = dateDebut; }
    public Date getDateFin() { return dateFin; }
    public void setDateFin(Date dateFin) { this.dateFin = dateFin; }
    
    public Projet getProjet() { return projet; }
    public void setProjet(Projet projet) { this.projet = projet; }
}
