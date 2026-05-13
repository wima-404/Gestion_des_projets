package com.constructionxpert.models;

public class TacheRessource {
    private int id;
    private int tacheId;
    private int ressourceId;
    private int quantite;
    
    private Tache tache;
    private Ressource ressource;

    public TacheRessource() {}

    public TacheRessource(int id, int tacheId, int ressourceId, int quantite) {
        this.id = id;
        this.tacheId = tacheId;
        this.ressourceId = ressourceId;
        this.quantite = quantite;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getTacheId() { return tacheId; }
    public void setTacheId(int tacheId) { this.tacheId = tacheId; }
    public int getRessourceId() { return ressourceId; }
    public void setRessourceId(int ressourceId) { this.ressourceId = ressourceId; }
    public int getQuantite() { return quantite; }
    public void setQuantite(int quantite) { this.quantite = quantite; }

    public Tache getTache() { return tache; }
    public void setTache(Tache tache) { this.tache = tache; }
    public Ressource getRessource() { return ressource; }
    public void setRessource(Ressource ressource) { this.ressource = ressource; }
}
