-- Script de création de la base et des contraintes

CREATE TABLE PLATEFORME (
    idPlatforme INT PRIMARY KEY,
    nomPlatforme VARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE GENRE (
    idGenre INT PRIMARY KEY,
    nomGenre VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE EDITEUR (
    idEditeur INT PRIMARY KEY,
    nomEditeur VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE JEU (
    idJeu INT PRIMARY KEY,
    nomJeu VARCHAR(250) NOT NULL,
    idGenre INT NOT NULL FOREIGN KEY REFERENCES GENRE(idGenre)
);

-- idEditeur et annee acceptent NULL : ces informations manquent pour certains jeux.
CREATE TABLE VENTES (
    idVente INT PRIMARY KEY,
    rang INT NOT NULL,
    idJeu INT NOT NULL FOREIGN KEY REFERENCES JEU(idJeu),
    idEditeur INT FOREIGN KEY REFERENCES EDITEUR(idEditeur),
    idPlatforme INT NOT NULL FOREIGN KEY REFERENCES PLATEFORME(idPlatforme),
    annee SMALLINT NULL,
    venteNA DECIMAL(6,2) NOT NULL,
    venteEU DECIMAL(6,2) NOT NULL,
    venteJapon DECIMAL(6,2) NOT NULL,
    venteAutre DECIMAL(6,2) NOT NULL
);
