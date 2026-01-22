CREATE DATABASE IF NOT EXISTS TPDb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE TPDb;

CREATE TABLE user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    login VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL
);


CREATE TABLE auteur (
    matricule INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    genre VARCHAR(20) NOT NULL CHECK (genre IN ('Masculin', 'Feminin'))
);


CREATE TABLE livre (
    isbn INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(255) NOT NULL,
    description TEXT,
    date_edition DATE,
    editeur VARCHAR(50) NOT NULL CHECK (editeur IN ('ENI', 'DUNOD', 'FIRST')),
    matricule INT,
    FOREIGN KEY (matricule) REFERENCES auteur(matricule) ON DELETE SET NULL
);


INSERT INTO user (login, password, role) VALUES
('admin@test.com', 'admin123', 'Admin'),
('visiteur@test.com', 'visiteur123', 'Visiteur');


INSERT INTO auteur (nom, prenom, genre) VALUES
('Dupont', 'Jean', 'Masculin'),
('Martin', 'Sophie', 'Feminin');


INSERT INTO livre (titre, description, date_edition, editeur, matricule) VALUES
('Java pour les nuls', 'Introduction à Java', '2023-01-15', 'ENI', 1),
('Design Patterns', 'Les patterns de conception', '2023-06-20', 'DUNOD', 2);