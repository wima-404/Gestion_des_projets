CREATE DATABASE IF NOT EXISTS constructionxpert;
USE constructionxpert;

CREATE TABLE IF NOT EXISTS admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS projet (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    description TEXT,
    date_debut DATE,
    date_fin DATE,
    budget DOUBLE
);

CREATE TABLE IF NOT EXISTS tache (
    id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL,
    description TEXT,
    date_debut DATE,
    date_fin DATE,
    FOREIGN KEY (project_id) REFERENCES projet(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS ressource (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    type VARCHAR(50),
    quantite INT
);

CREATE TABLE IF NOT EXISTS tache_ressource (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tache_id INT NOT NULL,
    ressource_id INT NOT NULL,
    quantite INT,
    FOREIGN KEY (tache_id) REFERENCES tache(id) ON DELETE CASCADE,
    FOREIGN KEY (ressource_id) REFERENCES ressource(id) ON DELETE CASCADE
);


INSERT INTO admin (username, password) VALUES ('admin', 'admin') ON DUPLICATE KEY UPDATE id=id;
