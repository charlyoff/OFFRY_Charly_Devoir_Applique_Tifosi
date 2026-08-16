# Devoir applique - Base de donnees Tifosi

**Auteur :** Charly OFFRY
**SGBD :** MySQL 8.x

Ce depot contient le rendu SQL du devoir applique Tifosi : creation du schema relationnel, insertion des donnees de test et dix requetes de verification.

## Fichiers

- `01_creation.sql` : recree la base `tifosi`, l'utilisateur dedie et les huit tables du schema.
- `02_insertion.sql` : insere les donnees de test (marques, boissons, ingredients, focaccias et leurs compositions).
- `03_requetes.sql` : contient les dix requetes de verification, avec les resultats attendus et obtenus.

## Execution

Dans MySQL, executer les scripts dans cet ordre :

1. `01_creation.sql`
2. `02_insertion.sql`
3. `03_requetes.sql`

> Le premier script remet la base a zero avec `DROP DATABASE IF EXISTS tifosi` et recree l'utilisateur dedie. Il est donc rejouable.

## Verification

Les dix requetes ont ete executees avec succes sur MySQL. Elles verifient notamment les ingredients de la Raclaccia, les ingredients inutilises et les focaccias sans champignon.
