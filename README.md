
# Base de données Tifosi

Projet de base de données MySQL/MariaDB pour un restaurant de street‑food italien, **Tifosi**.  
Objectif : gérer les focaccias, les ingrédients, les boissons et les marques à partir de fichiers Excel fournis (boisson.xlsx, focaccia.xlsx, ingredient.xlsx, marque.xlsx).

---

## 1. Contenu du dépôt

- `data/`  
  Fichiers de données sources au format Excel :  
  - `boisson.xlsx` : liste des boissons et de leur marque.  
  - `focaccia.xlsx` : focaccias, prix et liste textuelle des ingrédients.  
  - `ingredient.xlsx` : liste des ingrédients avec un identifiant.  
  - `marque.xlsx` : liste des marques de boissons.

- `sql/`  
  Scripts SQL du projet :  
  - `create_schema.sql` : création de la base `tifosi`, des tables, des clés étrangères, des contraintes et des index.  
  - `insert_data.sql` : insertion des données issues des fichiers Excel dans les tables.  
  - `test_queries.sql` : requêtes de test (R1 à R10) pour vérifier la cohérence de la base.

- `docs_projet/`  
  Documents liés au sujet et aux tests :  
  - `brief_tifosi.pdf` : énoncé du projet.  
  - `R1.png` … `R10.png` : captures d’écran des résultats des requêtes R1 à R10.  
  - `requetes_commentaires.pdf` : description détaillée de chaque requête (but, SQL, résultat attendu/obtenu, commentaire).

---

## 2. Modèle de données

La base `tifosi` est une base relationnelle normalisée.

**Tables :**

- `marque (id_marque, nom_marque)`  
  Contient les marques de boissons (Coca-cola, Cristalline, Monster, Pepsico).

- `ingredient (id_ingredient, nom_ingredient)`  
  Contient les ingrédients disponibles pour composer les focaccias (Ail, Ananas, Base Tomate, Mozarella, etc.).

- `focaccia (id_focaccia, nom_focaccia, prix)`  
  Contient les focaccias proposées par le restaurant avec leur prix.

- `boisson (id_boisson, nom_boisson, id_marque)`  
  Contient les boissons, reliées à leur marque via `id_marque`.

- `focaccia_ingredient (id_focaccia, id_ingredient, quantite)`  
  Table de liaison many‑to‑many entre `focaccia` et `ingredient`, avec la quantité de chaque ingrédient (en grammes) déterminée à partir de focaccia.xlsx.

**Contraintes principales :**

- Clés primaires sur tous les identifiants (`id_marque`, `id_ingredient`, `id_focaccia`, `id_boisson`).  
- Clés étrangères :  
  - `boisson.id_marque` → `marque.id_marque`  
  - `focaccia_ingredient.id_focaccia` → `focaccia.id_focaccia`  
  - `focaccia_ingredient.id_ingredient` → `ingredient.id_ingredient`  
- Contraintes d’intégrité :  
  - `NOT NULL` sur les colonnes obligatoires.  
  - `UNIQUE` sur les noms (`nom_marque`, `nom_ingredient`, `nom_focaccia`, `nom_boisson`).  
  - `CHECK` pour garantir des valeurs cohérentes (prix > 0, quantite > 0, nom non vide).  

---

## 3. Pré‑requis

- MySQL ou MariaDB installé (localement ou via XAMPP/WAMP/MAMP).  
- Un client SQL (phpMyAdmin, MySQL Workbench ou ligne de commande).  
- Git / GitHub si vous souhaitez cloner et versionner le projet.

---

## 4. Installation et exécution des scripts

1. **Création du schéma**

   Dans votre client MySQL/MariaDB, sélectionnez la base de travail puis exécutez :

   ```sql
   SOURCE sql/create_schema.sql;
