-- ============================================================================
-- create_schema.sql — Base Tifosi (MariaDB / MySQL)
-- Objectif : gérer focaccias, ingrédients, marques, boissons
--
-- Sources Excel :
--   - marque.xlsx     : (id_marque, nom_marque)
--   - ingredient.xlsx : (id_ingredient, nom_ingredient)
--   - boisson.xlsx    : (id_boisson, nom_boisson, marque)
--                       -> boisson.id_marque -> marque.id_marque
--   - focaccia.xlsx   : (id_focaccia, nom_focaccia, prix, ingrédients)
--                       la colonne "ingrédients" est transformée en lignes dans focaccia_ingredient
--
-- Encodage : utf8mb4 (accents OK : “Américaine”, “zéro”, “jambon fumé”, “œuf”…)
-- Moteur   : InnoDB (clés étrangères)
-- ============================================================================

DROP DATABASE IF EXISTS tifosi;
CREATE DATABASE tifosi
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;
USE tifosi;

DROP TABLE IF EXISTS focaccia_ingredient;
DROP TABLE IF EXISTS boisson;
DROP TABLE IF EXISTS focaccia;
DROP TABLE IF EXISTS ingredient;
DROP TABLE IF EXISTS marque;

CREATE TABLE marque (
  id_marque INT PRIMARY KEY,
  nom_marque VARCHAR(100) NOT NULL,
  CONSTRAINT uq_marque_nom UNIQUE (nom_marque),
  CONSTRAINT chk_marque_nom_not_empty CHECK (nom_marque <> '')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE ingredient (
  id_ingredient INT PRIMARY KEY,
  nom_ingredient VARCHAR(100) NOT NULL,
  CONSTRAINT uq_ingredient_nom UNIQUE (nom_ingredient),
  CONSTRAINT chk_ingredient_nom_not_empty CHECK (nom_ingredient <> '')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE focaccia (
  id_focaccia INT PRIMARY KEY,
  nom_focaccia VARCHAR(120) NOT NULL,
  prix DECIMAL(5,2) NOT NULL,
  CONSTRAINT uq_focaccia_nom UNIQUE (nom_focaccia),
  CONSTRAINT chk_focaccia_prix_positive CHECK (prix > 0),
  CONSTRAINT chk_focaccia_nom_not_empty CHECK (nom_focaccia <> '')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE boisson (
  id_boisson INT PRIMARY KEY,
  nom_boisson VARCHAR(120) NOT NULL,
  id_marque INT NOT NULL,
  CONSTRAINT uq_boisson_nom UNIQUE (nom_boisson),
  CONSTRAINT chk_boisson_nom_not_empty CHECK (nom_boisson <> ''),
  CONSTRAINT fk_boisson_marque
    FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE focaccia_ingredient (
  id_focaccia INT NOT NULL,
  id_ingredient INT NOT NULL,
  quantite INT NOT NULL CHECK (quantite > 0),
  PRIMARY KEY (id_focaccia, id_ingredient),
  FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE INDEX idx_boisson_marque   ON boisson(id_marque);
CREATE INDEX idx_fi_ingredient    ON focaccia_ingredient(id_ingredient);
CREATE INDEX idx_fi_focaccia      ON focaccia_ingredient(id_focaccia);

