-- requêtes d'analyse (les graphiques ont été produits avec SQLPad).

-- 1. Plateformes ayant vendu plus de 20 millions de jeux en Europe depuis 2010
SELECT nomPlatforme
FROM (
    SELECT idPlatforme, SUM(venteEU) AS nbJeux
    FROM VENTES
    WHERE annee >= 2010  -- corrigé après le rendu : > 2010 excluait l'année 2010
    GROUP BY idPlatforme
) AS ventePlatformeEU
JOIN PLATEFORME p ON ventePlatformeEU.idPlatforme = p.idPlatforme
WHERE ventePlatformeEU.nbJeux > 20;

-- 2. Éditeurs de jeux PS4 dépassant 2 millions de ventes, du plus grand au plus petit
SELECT nomEditeur
FROM (
    SELECT idEditeur, SUM(venteEU + venteJapon + venteNA + venteAutre) AS sommeVente
    FROM VENTES AS v
    JOIN PLATEFORME AS p ON v.idPlatforme = p.idPlatforme
    WHERE nomPlatforme = 'PS4'
    GROUP BY idEditeur
) AS sv
JOIN EDITEUR e ON e.idEditeur = sv.idEditeur
WHERE sv.sommeVente >= 2
ORDER BY sommeVente DESC;

-- 3. Évolution des ventes par genre en Amérique du Nord de 2000 à 2010 (graphique)
SELECT nomGenre, annee - 2000 AS periode, SUM(venteNA) AS sommeVente
FROM VENTES AS v
JOIN JEU j ON v.idJeu = j.idJeu
JOIN GENRE g ON j.idGenre = g.idGenre
WHERE v.annee BETWEEN 2000 AND 2010
GROUP BY nomGenre, annee
ORDER BY annee ASC, nomGenre;

-- 4. Nombre de jeux édités par genre et par décennie (graphique)
SELECT nomGenre, COUNT(v.idJeu) AS nbJeux, periode
FROM (
    SELECT *,
        (CASE
            WHEN annee BETWEEN 1980 AND 1989 THEN '1980-1989'
            WHEN annee BETWEEN 1990 AND 1999 THEN '1990-1999'
            WHEN annee BETWEEN 2000 AND 2009 THEN '2000-2009'
            WHEN annee >= 2010 THEN '2010 et plus'
            ELSE 'Année inconnue'  -- corrigé après le rendu : les jeux sans année étaient comptés dans « 2010 et plus »
        END) AS periode
    FROM VENTES
) AS v
JOIN JEU j ON v.idJeu = j.idJeu
JOIN GENRE g ON j.idGenre = g.idGenre
GROUP BY nomGenre, periode
ORDER BY nomGenre, periode;

-- 5.1. Ventes par année et par zone géographique depuis 1980 (graphique)
SELECT SUM(venteEU) AS nbJeux, annee - 1980 AS periode, 'Europe' AS region
FROM VENTES
GROUP BY annee
UNION ALL
SELECT SUM(venteAutre) AS nbJeux, annee - 1980 AS periode, 'Autre' AS region
FROM VENTES
GROUP BY annee
UNION ALL
SELECT SUM(venteJapon) AS nbJeux, annee - 1980 AS periode, 'Japon' AS region
FROM VENTES
GROUP BY annee
UNION ALL
SELECT SUM(venteNA) AS nbJeux, annee - 1980 AS periode, 'USA' AS region
FROM VENTES
GROUP BY annee;

-- 5.2. Ventes totales par plateforme, en millions (graphique)
SELECT *
FROM (
    SELECT SUM(venteEU + venteAutre + venteJapon + venteNA) AS nbVentes, nomPlatforme
    FROM VENTES AS v
    JOIN PLATEFORME AS p ON v.idPlatforme = p.idPlatforme
    GROUP BY nomPlatforme
) AS ventesPlatforme
ORDER BY ventesPlatforme.nbVentes ASC;
