-- ============================================================================
-- test_queries.sql — 10 requêtes de vérification (tifosi)
-- Auteur : Johanne 
-- Date   : 10/02/2026
-- Version: 1.0
-- ============================================================================

USE tifosi;

-- R1 – Liste des focaccias par ordre alphabétique avec prix
SELECT nom_focaccia, prix
FROM focaccia
ORDER BY nom_focaccia ASC;

-- R2 – Nombre total d'ingrédients
SELECT COUNT(*) AS nb_ingredients
FROM ingredient;

-- R3 – Prix moyen des focaccias (arrondi à 2 décimales)
SELECT ROUND(AVG(prix), 2) AS prix_moyen
FROM focaccia;

-- R4 – Liste des boissons avec le nom de la marque (tri par boisson)
SELECT b.nom_boisson, m.nom_marque
FROM boisson AS b
JOIN marque AS m ON b.id_marque = m.id_marque
ORDER BY b.nom_boisson ASC;

-- R5 – Ingrédients et quantités pour la focaccia Raclaccia
SELECT f.nom_focaccia, i.nom_ingredient, fi.quantite
FROM focaccia AS f
JOIN focaccia_ingredient AS fi ON f.id_focaccia = fi.id_focaccia
JOIN ingredient AS i ON fi.id_ingredient = i.id_ingredient
WHERE f.nom_focaccia = 'Raclaccia'
ORDER BY i.nom_ingredient ASC;

-- R6 – Nombre d'ingrédients par focaccia (inclut celles sans ingrédients)
SELECT f.nom_focaccia, COUNT(fi.id_ingredient) AS nb_ingredients
FROM focaccia AS f
LEFT JOIN focaccia_ingredient AS fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia, f.nom_focaccia
ORDER BY nb_ingredients DESC, f.nom_focaccia ASC;

-- R7 – Focaccia(s) avec le plus grand nombre d'ingrédients (gère ex-aequo)
SELECT f.nom_focaccia, COUNT(fi.id_ingredient) AS nb_ingredients
FROM focaccia AS f
JOIN focaccia_ingredient AS fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia, f.nom_focaccia
HAVING COUNT(fi.id_ingredient) = (
  SELECT MAX(t.cnt)
  FROM (
    SELECT COUNT(*) AS cnt
    FROM focaccia_ingredient
    GROUP BY id_focaccia
  ) AS t
);

-- R8 – Focaccias contenant l’ingrédient "Ail"
SELECT DISTINCT f.nom_focaccia
FROM focaccia AS f
JOIN focaccia_ingredient AS fi ON f.id_focaccia = fi.id_focaccia
JOIN ingredient AS i ON fi.id_ingredient = i.id_ingredient
WHERE i.nom_ingredient = 'Ail'
ORDER BY f.nom_focaccia ASC;

-- R9 – Focaccias ne contenant pas l’ingrédient "Champignon"
SELECT f.nom_focaccia
FROM focaccia AS f
WHERE NOT EXISTS (
  SELECT 1
  FROM focaccia_ingredient AS fi
  JOIN ingredient AS i ON i.id_ingredient = fi.id_ingredient
  WHERE fi.id_focaccia = f.id_focaccia
    AND i.nom_ingredient = 'Champignon'
)
ORDER BY f.nom_focaccia ASC;

-- R10 – Ingrédients non utilisés dans aucune focaccia
SELECT i.nom_ingredient
FROM ingredient AS i
LEFT JOIN focaccia_ingredient AS fi ON i.id_ingredient = fi.id_ingredient
WHERE fi.id_ingredient IS NULL
ORDER BY i.nom_ingredient ASC;
