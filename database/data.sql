CREATE DATABASE moto;
USE moto;
DROP TABLE IF EXISTS tourne
CREATE TABLE tourne(
    id int PRIMARY KEY AUTOINCREMENT,
    date_debut date NOT NULL,
    date_fin date NOT NULL,
    kilometre_effectue int,
    montant_recette int NOT NULL,
    montant_carburant int NOT NULL
);
INSERT INTO tourne (date_debut, date_fin, kilometre_effectue, montant_recette, montant_carburant) VALUES (?, ?, ?, ?, ?)
    ('2026-12-03 11:06:12', '2026-12-03 13:23:12', '8', 3460000, 10000),
    ('2026-12-04 11:00:12', '2026-12-04 12:01:12', '6', 4500000, 1000),
    ('2026-12-05 09:30:00', '2026-12-05 12:30:00', '14', 3500000, 20000),
    ('2026-12-06 14:15:00', '2026-12-06 15:45:00', '5', 2900000, 95000);