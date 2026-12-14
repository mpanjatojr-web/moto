<?php
//Créer la base sqlite
$pdo = new PDO('sqlite:' . __DIR__ . '/app.sqlite');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$pdo->exec('DROP TABLE IF EXISTS tourne');
$pdo->exec('CREATE TABLE tourne(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    date_debut TEXT NOT NULL,
    date_fin TEXT NOT NULL,
    kilometre_effectue FLOAT,
    montant_recette INTEGER NOT NULL,
    montant_carburant INTEGER NOT NULL
)');
$st=$pdo->prepare('INSERT INTO tourne (date_debut, date_fin, kilometre_effectue, montant_recette, montant_carburant) VALUES (?, ?, ?, ?, ?)');
foreach([
    ['2026-12-03 11:06:12', '2026-12-03 13:23:12', '8', 3460000, 10000],
    ['2026-12-04 11:00:12', '2026-12-04 12:01:12', '6', 4500000, 1000],
    ['2026-12-05 09:30:00', '2026-12-05 12:30:00', '14', 3500000, 20000],
    ['2026-12-06 14:15:00', '2026-12-06 15:45:00', '5', 2900000, 95000],
] as $row){
    $st->execute($row);
}
echo "Base créée : database/app.sqlite\n";