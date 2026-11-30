-- Lignes contenant au moins une valeur manquante (notée 'N/A' dans le fichier)
SELECT *
FROM dbo.vgsales
WHERE Rank = 'N/A'
   OR Name = 'N/A'
   OR Platform = 'N/A'
   OR Year = 'N/A'
   OR Genre = 'N/A'
   OR Publisher = 'N/A'
   OR NA_Sales = 'N/A'
   OR EU_Sales = 'N/A'
   OR JP_Sales = 'N/A'
   OR Other_Sales = 'N/A'
   OR Global_Sales = 'N/A';

-- Longueur maximale des noms de jeux, pour dimensionner la colonne
SELECT MAX(LEN(Name)) AS LongueurMax
FROM dbo.vgsales;
