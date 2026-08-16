-- ============================================================
-- DEVOIR APPLIQUE - Concevoir une base de donnees avec MySQL
-- Fichier : 03_requetes.sql
-- Objet   : les 10 requetes de verification de la base tifosi.
--           Pour chaque requete : numero, but, code SQL,
--           resultat attendu (calcule a la main depuis les fichiers
--           xlsx), resultat obtenu (execution reelle sous MySQL 8.0),
--           et commentaire sur les eventuels ecarts.
-- Auteur  : Charly OFFRY
-- ============================================================

SET NAMES utf8mb4;
USE tifosi;


-- ============================================================
-- Requete 1 : Afficher la liste des noms des focaccias par ordre alphabétique croissant
-- ============================================================
-- Resultat attendu : 8 noms, de Américaine à Tradizione (tri alphabétique,
-- la collation utf8mb4_unicode_ci ignore les accents pour le tri).
SELECT nom
FROM foccacia
ORDER BY nom ASC;

-- Resultat obtenu :
--   +-----------------+
--   | nom             |
--   +-----------------+
--   | Américaine      |
--   | Emmentalaccia   |
--   | Gorgonzollaccia |
--   | Hawaienne       |
--   | Mozaccia        |
--   | Paysanne        |
--   | Raclaccia       |
--   | Tradizione      |
--   +-----------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.


-- ============================================================
-- Requete 2 : Afficher le nombre total d'ingrédients
-- ============================================================
-- Resultat attendu : 25 (le fichier ingredient.xlsx contient 25 lignes).
SELECT COUNT(*) AS nombre_total_ingredients
FROM ingredient;

-- Resultat obtenu :
--   +--------------------------+
--   | nombre_total_ingredients |
--   +--------------------------+
--   |                       25 |
--   +--------------------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.


-- ============================================================
-- Requete 3 : Afficher le prix moyen des focaccias
-- ============================================================
-- Resultat attendu : 10.375 euros (somme des 8 prix = 83.00, divisée par 8).
SELECT AVG(prix) AS prix_moyen
FROM foccacia;

-- Resultat obtenu :
--   +------------+
--   | prix_moyen |
--   +------------+
--   |  10.375000 |
--   +------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.


-- ============================================================
-- Requete 4 : Afficher la liste des boissons avec leur marque, triée par nom de boisson
-- ============================================================
-- Resultat attendu : 12 lignes, de Capri-sun (Coca-cola) à Pepsi Max Zéro (Pepsico).
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
INNER JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom ASC;

-- Resultat obtenu :
--   +---------------------------+-------------+
--   | boisson                   | marque      |
--   +---------------------------+-------------+
--   | Capri-sun                 | Coca-cola   |
--   | Coca-cola original        | Coca-cola   |
--   | Coca-cola zéro            | Coca-cola   |
--   | Eau de source             | Cristalline |
--   | Fanta citron              | Coca-cola   |
--   | Fanta orange              | Coca-cola   |
--   | Lipton Peach              | Pepsico     |
--   | Lipton zéro citron        | Pepsico     |
--   | Monster energy ultra blue | Monster     |
--   | Monster energy ultra gold | Monster     |
--   | Pepsi                     | Pepsico     |
--   | Pepsi Max Zéro            | Pepsico     |
--   +---------------------------+-------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.


-- ============================================================
-- Requete 5 : Afficher la liste des ingrédients pour une Raclaccia
-- ============================================================
-- Resultat attendu : 7 ingrédients : Base Tomate, Raclette, Cresson, Ail,
-- Champignon, Parmesan, Poivre (source : focaccia.xlsx).
SELECT i.nom AS ingredient
FROM ingredient i
INNER JOIN comprend c ON i.id_ingredient = c.id_ingredient
INNER JOIN foccacia f ON c.id_foccacia = f.id_foccacia
WHERE f.nom = 'Raclaccia';

-- Resultat obtenu :
--   +-------------+
--   | ingredient  |
--   +-------------+
--   | Ail         |
--   | Base Tomate |
--   | Champignon  |
--   | Cresson     |
--   | Parmesan    |
--   | Poivre      |
--   | Raclette    |
--   +-------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.


-- ============================================================
-- Requete 6 : Afficher le nom et le nombre d'ingrédients pour chaque focaccia
-- ============================================================
-- Resultat attendu : 8 lignes : Américaine 8, Emmentalaccia 7, Gorgonzollaccia 8,
-- Hawaienne 9, Mozaccia 10, Paysanne 12, Raclaccia 7, Tradizione 9.
SELECT f.nom, COUNT(c.id_ingredient) AS nb_ingredients
FROM foccacia f
INNER JOIN comprend c ON f.id_foccacia = c.id_foccacia
GROUP BY f.id_foccacia, f.nom
ORDER BY f.nom ASC;

-- Resultat obtenu :
--   +-----------------+----------------+
--   | nom             | nb_ingredients |
--   +-----------------+----------------+
--   | Américaine      |              8 |
--   | Emmentalaccia   |              7 |
--   | Gorgonzollaccia |              8 |
--   | Hawaienne       |              9 |
--   | Mozaccia        |             10 |
--   | Paysanne        |             12 |
--   | Raclaccia       |              7 |
--   | Tradizione      |              9 |
--   +-----------------+----------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.


-- ============================================================
-- Requete 7 : Afficher le nom de la focaccia qui a le plus d'ingrédients
-- ============================================================
-- Resultat attendu : Paysanne, avec 12 ingrédients.
SELECT f.nom, COUNT(c.id_ingredient) AS nb_ingredients
FROM foccacia f
INNER JOIN comprend c ON f.id_foccacia = c.id_foccacia
GROUP BY f.id_foccacia, f.nom
ORDER BY nb_ingredients DESC
LIMIT 1;

-- Resultat obtenu :
--   +----------+----------------+
--   | nom      | nb_ingredients |
--   +----------+----------------+
--   | Paysanne |             12 |
--   +----------+----------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.


-- ============================================================
-- Requete 8 : Afficher la liste des focaccia qui contiennent de l'ail
-- ============================================================
-- Resultat attendu : 4 focaccias : Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne.
SELECT f.nom
FROM foccacia f
INNER JOIN comprend c ON f.id_foccacia = c.id_foccacia
INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail';

-- Resultat obtenu :
--   +-----------------+
--   | nom             |
--   +-----------------+
--   | Mozaccia        |
--   | Gorgonzollaccia |
--   | Raclaccia       |
--   | Paysanne        |
--   +-----------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.


-- ============================================================
-- Requete 9 : Afficher la liste des ingrédients inutilisés
-- ============================================================
-- Resultat attendu : 2 ingrédients : Salami et Tomate cerise, présents dans
-- ingredient.xlsx mais dans aucune composition de focaccia.
SELECT i.nom AS ingredient_inutilise
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_ingredient IS NULL;

-- Resultat obtenu :
--   +----------------------+
--   | ingredient_inutilise |
--   +----------------------+
--   | Salami               |
--   | Tomate cerise        |
--   +----------------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.


-- ============================================================
-- Requete 10 : Afficher la liste des focaccia qui n'ont pas de champignons
-- ============================================================
-- Resultat attendu : 2 focaccias : Hawaienne et Américaine (les 6 autres
-- contiennent toutes du champignon).
SELECT f.nom
FROM foccacia f
WHERE f.id_foccacia NOT IN (
  SELECT c.id_foccacia
  FROM comprend c
  INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
  WHERE i.nom = 'Champignon'
);

-- Resultat obtenu :
--   +-------------+
--   | nom         |
--   +-------------+
--   | Américaine  |
--   | Hawaienne   |
--   +-------------+
--
-- Ecart : aucun, le resultat obtenu correspond au resultat attendu.
