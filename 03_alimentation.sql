-- Requêtes SQL permettant d’alimenter les tables

INSERT INTO GENRE (idGenre, nomGenre)
SELECT ROW_NUMBER() OVER (ORDER BY Genre) AS idGenre,
       Genre
FROM (
    SELECT DISTINCT Genre
    FROM VGSALES
    WHERE Genre <> 'N/A'
) LISTE_GENRES;

INSERT INTO PLATEFORME (idPlatforme, nomPlatforme)
SELECT ROW_NUMBER() OVER (ORDER BY Platform) AS idPlatforme,
       Platform
FROM (
    SELECT DISTINCT Platform
    FROM VGSALES
    WHERE Platform <> 'N/A'
) LISTE_PLATEFORMES;

INSERT INTO EDITEUR (idEditeur, nomEditeur)
SELECT ROW_NUMBER() OVER (ORDER BY Publisher) AS idEditeur,
       Publisher
FROM (
    SELECT DISTINCT Publisher
    FROM VGSALES
    WHERE Publisher <> 'N/A'
) LISTE_EDITEURS;

INSERT INTO JEU (idJeu, nomJeu, idGenre)
SELECT ROW_NUMBER() OVER (ORDER BY Name) AS idJeu,
       v.Name,
       g.idGenre
FROM (
    SELECT DISTINCT Name, Genre
    FROM VGSALES
    WHERE Genre <> 'N/A'
) v
JOIN GENRE g
    ON v.Genre = g.nomGenre;

-- LEFT JOIN sur EDITEUR pour garder les ventes dont l'éditeur est inconnu.
INSERT INTO VENTES (
    idVente,
    rang,
    idJeu,
    idEditeur,
    idPlatforme,
    annee,
    venteNA,
    venteEU,
    venteJapon,
    venteAutre
)
SELECT
    ROW_NUMBER() OVER (ORDER BY v.Rank, v.Name) AS idVente,
    v.Rank,
    j.idJeu,
    e.idEditeur,
    p.idPlatforme,
    NULLIF(v.Year, 'N/A'),
    v.NA_Sales,
    v.EU_Sales,
    v.JP_Sales,
    v.Other_Sales
FROM VGSALES v
JOIN JEU j
    ON v.Name = j.nomJeu
JOIN PLATEFORME p
    ON v.Platform = p.nomPlatforme
LEFT JOIN EDITEUR e
    ON NULLIF(v.Publisher, 'N/A') = e.nomEditeur;
