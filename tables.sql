-- Active: 1761055692295@@127.0.0.1@3306@Takalo
CREATE DATABASE Takalo;

USE Takalo;

CREATE TABLE users (
    idUser INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE objets (
    idObjet INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    descriptionObjet TEXT,
    idUser INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (idUser) REFERENCES users(idUser)
);

CREATE TABLE echanges (
    idEchange INT AUTO_INCREMENT PRIMARY KEY,
    idObjet1 INT,
    idObjet2 INT,
    dateEchange TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (idObjet1) REFERENCES objets(idObjet),
    FOREIGN KEY (idObjet2) REFERENCES objets(idObjet)
);

CREATE TABLE statuts (
    idStatus INT AUTO_INCREMENT PRIMARY KEY,
    nomStatus VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE echange_statuts (
    idEchange INT,
    idStatus INT,
    FOREIGN KEY (idEchange) REFERENCES echanges(idEchange),
    FOREIGN KEY (idStatus) REFERENCES statuts(idStatus)
);

CREATE TABLE images (
    idImage INT AUTO_INCREMENT PRIMARY KEY,
    idObjet INT,
    urlImage VARCHAR(255) NOT NULL,
    FOREIGN KEY (idObjet) REFERENCES objets(idObjet)
);

CREATE OR REPLACE VIEW objet_details AS
SELECT
    o.idObjet,
    o.nom,
    o.descriptionObjet,
    u.idUser,
    u.username,
    o.created_at
FROM objets o
JOIN users u ON o.idUser = u.idUser;

CREATE OR REPLACE VIEW echange_details AS
SELECT
    e.idEchange,
    o1.idObjet AS idObjet1,
    o1.nom AS nomObjet1,
    o1.idUser AS idProprietaire1,
    o1.username AS proprietaire1,
    o2.idObjet AS idObjet2,
    o2.nom AS nomObjet2,
    o2.idUser AS idProprietaire2,
    o2.username AS proprietaire2,
    e.dateEchange,
    s.idStatus,
    s.nomStatus
FROM echanges e
JOIN objet_details o1 ON e.idObjet1 = o1.idObjet
JOIN objet_details o2 ON e.idObjet2 = o2.idObjet
JOIN echange_statuts es ON e.idEchange = es.idEchange
JOIN statuts s ON es.idStatus = s.idStatus;

select * from echange_details;

-- ============================================
-- DONNÉES DE TEST
-- ============================================

-- Insertion des 2 utilisateurs
INSERT INTO users (username, email, password_hash) VALUES
('alice', 'alice@example.com', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36gZvWFm'),
('bob', 'bob@example.com', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36gZvWFm');

-- Insertion des 4 objets (2 pour chaque utilisateur)
INSERT INTO objets (nom, descriptionObjet, idUser) VALUES
('Vélo de montagne', 'Vélo VTT 26 pouces en bon état', 1),
('Livre de fiction', 'Collection complète du Seigneur des Anneaux', 1),
('Guitare classique', 'Guitare espagnole 6 cordes', 2),
('Console Nintendo Switch', 'Console avec 2 manettes et jeux inclus', 2);

-- Insertion des 3 statuts
INSERT INTO statuts (nomStatus) VALUES
('valide'),
('attente'),
('refus');

-- Insertion des échanges
INSERT INTO echanges (idObjet1, idObjet2, dateEchange) VALUES
(1, 3, '2026-02-01 10:30:00'),  -- Vélo de montagne (Alice) <-> Guitare classique (Bob)
(2, 4, '2026-02-05 14:15:00'),  -- Livre de fiction (Alice) <-> Console Nintendo Switch (Bob)
(1, 4, '2026-02-08 09:45:00');  -- Vélo de montagne (Alice) <-> Console Nintendo Switch (Bob)

-- Association des statuts aux échanges
INSERT INTO echange_statuts (idEchange, idStatus) VALUES
(1, 2),  -- Échange 1 : attente
(2, 2),  -- Échange 2 : attente
(3, 2);  -- Échange 3 : attente