
DROP DATABASE IF EXISTS moto;
CREATE DATABASE moto CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE moto;



CREATE TABLE livreur (
    id  INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE moto (
    id                 INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation    VARCHAR(20) NOT NULL UNIQUE,
    versement_minimum  INT NOT NULL DEFAULT 0
);

CREATE TABLE depot (
    id  INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE zone_livraison (
    id  INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);


CREATE TABLE trajet (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    depot_id  INT NOT NULL,
    zone_id   INT NOT NULL,
    km        DECIMAL(6,2) NOT NULL,
    UNIQUE (depot_id, zone_id),
    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (zone_id)  REFERENCES zone_livraison(id)
);


CREATE TABLE tournee (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    moto_id     INT NOT NULL,
    livreur_id  INT NOT NULL,
    trajet_id   INT NOT NULL,
    date_debut  DATETIME NOT NULL,
    date_fin    DATETIME NOT NULL,
    recette     INT NOT NULL DEFAULT 0,   
    carburant   INT NOT NULL DEFAULT 0,   
    CHECK (date_fin > date_debut),
    FOREIGN KEY (moto_id)    REFERENCES moto(id),
    FOREIGN KEY (livreur_id) REFERENCES livreur(id),
    FOREIGN KEY (trajet_id)  REFERENCES trajet(id)
);


CREATE TABLE panne (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    moto_id     INT NOT NULL,
    date_debut  DATE NOT NULL,
    date_fin    DATE NOT NULL,
    CHECK (date_fin >= date_debut),
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);


CREATE TABLE param_salaire (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    date_application  DATE NOT NULL UNIQUE,
    pct_normal        DECIMAL(5,2) NOT NULL,  
    pct_reduit        DECIMAL(5,2) NOT NULL   
);