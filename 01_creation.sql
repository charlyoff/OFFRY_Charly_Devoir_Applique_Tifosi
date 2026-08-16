-- ============================================================
-- DEVOIR APPLIQUE - Concevoir une base de donnees avec MySQL
-- Fichier : 01_creation.sql
-- Objet   : creation de la base tifosi, de l'utilisateur tifosi
--           et du schema complet (8 tables) d'apres le MCD fourni.
-- Auteur  : Charly OFFRY
-- SGBD    : MySQL 8.x
-- ============================================================

-- Remarque orthographe : le MCD fourni ecrit "foccacia" (entite),
-- les fichiers de donnees ecrivent "focaccia". Je suis le MCD,
-- qui est le modele de reference, et je garde cette graphie partout.

-- On repart de zero si le script est rejoue (pratique pour la correction).
DROP DATABASE IF EXISTS tifosi;
DROP USER IF EXISTS 'tifosi'@'localhost';

-- ------------------------------------------------------------
-- 1. Creation de la base de donnees
-- ------------------------------------------------------------
-- utf8mb4 : gere tous les caracteres accentues (é, è, œ...).
CREATE DATABASE tifosi
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- 2. Creation de l'utilisateur tifosi
-- ------------------------------------------------------------
-- Securite : les droits sont limites a la base tifosi uniquement
-- (jamais de compte root pour administrer une application).
CREATE USER 'tifosi'@'localhost' IDENTIFIED BY 'Tifosi@2026!';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

USE tifosi;

-- ------------------------------------------------------------
-- 3. Tables issues des entites du MCD (les parents d'abord,
--    car les cles etrangeres exigent que la table referencee existe)
-- ------------------------------------------------------------

-- Entite marque
CREATE TABLE marque (
  id_marque INT NOT NULL AUTO_INCREMENT,
  nom       VARCHAR(50) NOT NULL UNIQUE,
  PRIMARY KEY (id_marque)
) ENGINE = InnoDB;

-- Entite boisson
-- Association "appartient" (boisson 1,1 - marque 0,n) :
-- chaque boisson appartient a exactement UNE marque
-- => cle etrangere id_marque obligatoire (NOT NULL) dans boisson.
CREATE TABLE boisson (
  id_boisson INT NOT NULL AUTO_INCREMENT,
  nom        VARCHAR(50) NOT NULL UNIQUE,
  id_marque  INT NOT NULL,
  PRIMARY KEY (id_boisson),
  CONSTRAINT fk_boisson_marque
    FOREIGN KEY (id_marque) REFERENCES marque (id_marque)
) ENGINE = InnoDB;

-- Entite ingredient
CREATE TABLE ingredient (
  id_ingredient INT NOT NULL AUTO_INCREMENT,
  nom           VARCHAR(50) NOT NULL UNIQUE,
  PRIMARY KEY (id_ingredient)
) ENGINE = InnoDB;

-- Entite foccacia
CREATE TABLE foccacia (
  id_foccacia INT NOT NULL AUTO_INCREMENT,
  nom         VARCHAR(50) NOT NULL UNIQUE,
  prix        DECIMAL(5,2) NOT NULL CHECK (prix > 0),
  PRIMARY KEY (id_foccacia)
) ENGINE = InnoDB;

-- Entite client
-- email UNIQUE : deux clients ne peuvent pas partager la meme adresse.
-- code_postal INT pour respecter le MCD (en pratique un VARCHAR(5)
-- serait preferable pour conserver les zeros initiaux, ex. 01000).
CREATE TABLE client (
  id_client   INT NOT NULL AUTO_INCREMENT,
  nom         VARCHAR(50) NOT NULL,
  email       VARCHAR(150) NOT NULL UNIQUE,
  code_postal INT NOT NULL,
  PRIMARY KEY (id_client)
) ENGINE = InnoDB;

-- Entite menu
-- Associations "est constitue" (menu 1,1 - foccacia 0,n) et
-- "contient" (menu 1,1 - boisson 0,n) : un menu est compose
-- d'exactement UNE foccacia et UNE boisson
-- => deux cles etrangeres obligatoires dans menu.
CREATE TABLE menu (
  id_menu     INT NOT NULL AUTO_INCREMENT,
  nom         VARCHAR(50) NOT NULL,
  prix        DECIMAL(5,2) NOT NULL CHECK (prix > 0),
  id_foccacia INT NOT NULL,
  id_boisson  INT NOT NULL,
  PRIMARY KEY (id_menu),
  CONSTRAINT fk_menu_foccacia
    FOREIGN KEY (id_foccacia) REFERENCES foccacia (id_foccacia),
  CONSTRAINT fk_menu_boisson
    FOREIGN KEY (id_boisson) REFERENCES boisson (id_boisson)
) ENGINE = InnoDB;

-- ------------------------------------------------------------
-- 4. Tables issues des associations plusieurs-a-plusieurs (0,n - 0,n)
--    Regle du cours : association n-n => table dont la cle primaire
--    est composee des deux cles etrangeres, et les attributs de
--    l'association deviennent des colonnes.
-- ------------------------------------------------------------

-- Association "comprend" (foccacia 0,n - ingredient 0,n) + attribut quantite
CREATE TABLE comprend (
  id_foccacia   INT NOT NULL,
  id_ingredient INT NOT NULL,
  quantite      INT NOT NULL CHECK (quantite > 0),  -- en grammes
  PRIMARY KEY (id_foccacia, id_ingredient),
  CONSTRAINT fk_comprend_foccacia
    FOREIGN KEY (id_foccacia) REFERENCES foccacia (id_foccacia),
  CONSTRAINT fk_comprend_ingredient
    FOREIGN KEY (id_ingredient) REFERENCES ingredient (id_ingredient)
) ENGINE = InnoDB;

-- Association "achete" (client 0,n - menu 0,n) + attribut date_achat
-- Remarque : ajouter date_achat a la cle primaire permettrait a un
-- client de racheter le meme menu un autre jour ; je garde ici la
-- traduction stricte du MCD vue en cours (PK = les deux FK).
CREATE TABLE achete (
  id_client  INT NOT NULL,
  id_menu    INT NOT NULL,
  date_achat DATE NOT NULL,
  PRIMARY KEY (id_client, id_menu),
  CONSTRAINT fk_achete_client
    FOREIGN KEY (id_client) REFERENCES client (id_client),
  CONSTRAINT fk_achete_menu
    FOREIGN KEY (id_menu) REFERENCES menu (id_menu)
) ENGINE = InnoDB;
