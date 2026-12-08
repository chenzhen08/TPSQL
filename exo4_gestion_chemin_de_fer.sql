CREATE DATABASE gestion_chemin_de_fer;
USE gestion_chemin_de_fer;

CREATE TABLE wagon (
  n_wagon INT(3) NOT NULL,
  type_wagon CHAR(60) NOT NULL,
  poids_vide DECIMAL(8,2),
  capacite INT,
  etat CHAR(20),
  gare CHAR(60),
  PRIMARY KEY (n_wagon)
);

CREATE TABLE train (
  n_train INT(3) NOT NULL,
  n_wagon INT(3) NOT NULL,
  PRIMARY KEY (n_train),
  FOREIGN KEY (n_wagon) REFERENCES wagon(n_wagon)
);

CREATE TABLE ligne (
  n_ligne INT(3) NOT NULL,
  rang INT(3),
  gare CHAR(60),
  PRIMARY KEY (n_ligne)
);

CREATE TABLE reseau (
  gare_origine CHAR(60) NOT NULL,
  gare_destination CHAR(60) NOT NULL,
  gare_suivante CHAR(60),
  n_ligne INT(3),
  PRIMARY KEY (gare_origine),
  FOREIGN KEY (n_ligne) REFERENCES ligne(n_ligne)
);

CREATE TABLE trafic (
  n_train INT(3) NOT NULL,
  n_ligne INT(3) NOT NULL,
  jour CHAR(20),
  PRIMARY KEY (n_train),
  FOREIGN KEY (n_train) REFERENCES train(n_train),
  FOREIGN KEY (n_ligne) REFERENCES ligne(n_ligne)
);

CREATE TABLE transport (
  client CHAR(80) NOT NULL,
  gare_origine CHAR(60),
  gare_destination CHAR(60),
  n_wagon INT(3),
  type_marchandise CHAR(60),
  poids_marchandise DECIMAL(8,2),
  date_chargement DATE,
  PRIMARY KEY (client),
  FOREIGN KEY (n_wagon) REFERENCES wagon(n_wagon)
);

SHOW TABLES;
DESCRIBE wagon;
DESCRIBE train;
DESCRIBE ligne;
DESCRIBE reseau;
DESCRIBE trafic;
DESCRIBE transport;

INSERT INTO wagon (n_wagon, type_wagon, poids_vide, capacite, etat, gare) VALUES
(1, 'Marchandise', 1000.0, 5000, 'Bon', 'Tana'),
(2, 'Passager', 800.0, 4000, 'Bon', 'Fianar'),
(3, 'Marchandise', 1200.0, 6000, 'Moyen', 'Toamasina'),
(4, 'Passager', 900.0, 4500, 'Bon', 'Mahajanga'),
(5, 'Marchandise', 1100.0, 5500, 'Bon', 'Toliara'),
(6, 'Passager', 850.0, 4200, 'Moyen', 'Antsiranana'),
(7, 'Marchandise', 1300.0, 6500, 'Bon', 'Antsirabe'),
(8, 'Passager', 950.0, 4800, 'Bon', 'Tana'),
(9, 'Marchandise', 1050.0, 5200, 'Moyen', 'Fianar'),
(10, 'Passager', 880.0, 4400, 'Bon', 'Toamasina'),
(11, 'Marchandise', 1150.0, 5800, 'Bon', 'Mahajanga'),
(12, 'Passager', 920.0, 4600, 'Moyen', 'Toliara'),
(13, 'Marchandise', 1250.0, 6200, 'Bon', 'Antsiranana'),
(14, 'Passager', 870.0, 4300, 'Bon', 'Antsirabe'),
(15, 'Marchandise', 1080.0, 5400, 'Moyen', 'Tana'),
(16, 'Passager', 910.0, 4550, 'Bon', 'Fianar'),
(17, 'Marchandise', 1180.0, 5900, 'Bon', 'Toamasina'),
(18, 'Passager', 890.0, 4450, 'Moyen', 'Mahajanga'),
(19, 'Marchandise', 1020.0, 5100, 'Bon', 'Toliara'),
(20, 'Passager', 860.0, 4250, 'Bon', 'Antsiranana'),
(21, 'Marchandise', 1220.0, 6100, 'Moyen', 'Antsirabe'),
(22, 'Passager', 930.0, 4650, 'Bon', 'Tana'),
(23, 'Marchandise', 1120.0, 5600, 'Bon', 'Fianar'),
(24, 'Passager', 840.0, 4100, 'Moyen', 'Toamasina'),
(25, 'Marchandise', 1280.0, 6400, 'Bon', 'Mahajanga');

INSERT INTO train (n_train, n_wagon) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
(6, 6), (7, 7), (8, 8), (9, 9), (10, 10),
(11, 11), (12, 12), (13, 13), (14, 14), (15, 15),
(16, 16), (17, 17), (18, 18), (19, 19), (20, 20),
(21, 21), (22, 22), (23, 23), (24, 24), (25, 25);

INSERT INTO ligne (n_ligne, rang, gare) VALUES
(1, 1, 'Tana'), (2, 2, 'Fianar'), (3, 3, 'Toamasina'), (4, 4, 'Mahajanga'), (5, 5, 'Toliara'),
(6, 6, 'Antsiranana'), (7, 7, 'Antsirabe'), (8, 8, 'Tana'), (9, 9, 'Fianar'), (10, 10, 'Toamasina'),
(11, 11, 'Mahajanga'), (12, 12, 'Toliara'), (13, 13, 'Antsiranana'), (14, 14, 'Antsirabe'), (15, 15, 'Tana'),
(16, 16, 'Fianar'), (17, 17, 'Toamasina'), (18, 18, 'Mahajanga'), (19, 19, 'Toliara'), (20, 20, 'Antsiranana'),
(21, 21, 'Antsirabe'), (22, 22, 'Tana'), (23, 23, 'Fianar'), (24, 24, 'Toamasina'), (25, 25, 'Mahajanga');

INSERT INTO reseau (gare_origine, gare_destination, gare_suivante, n_ligne) VALUES
('Tana', 'Fianar', 'Antsirabe', 1),
('Fianar', 'Toamasina', 'Tana', 2),
('Toamasina', 'Mahajanga', 'Tana', 3),
('Mahajanga', 'Toliara', 'Tana', 4),
('Toliara', 'Antsiranana', 'Tana', 5),
('Antsiranana', 'Antsirabe', 'Tana', 6),
('Antsirabe', 'Tana', 'Fianar', 7),
('Tana', 'Toamasina', 'Fianar', 8),
('Fianar', 'Mahajanga', 'Tana', 9),
('Toamasina', 'Toliara', 'Tana', 10),
('Mahajanga', 'Antsiranana', 'Tana', 11),
('Toliara', 'Antsirabe', 'Tana', 12),
('Antsiranana', 'Tana', 'Fianar', 13),
('Antsirabe', 'Fianar', 'Toamasina', 14),
('Tana', 'Mahajanga', 'Fianar', 15),
('Fianar', 'Toliara', 'Tana', 16),
('Toamasina', 'Antsiranana', 'Tana', 17),
('Mahajanga', 'Antsirabe', 'Tana', 18),
('Toliara', 'Tana', 'Fianar', 19),
('Antsiranana', 'Fianar', 'Toamasina', 20),
('Antsirabe', 'Toamasina', 'Mahajanga', 21),
('Tana', 'Toliara', 'Fianar', 22),
('Fianar', 'Antsiranana', 'Tana', 23),
('Toamasina', 'Antsirabe', 'Tana', 24),
('Mahajanga', 'Tana', 'Fianar', 25);

INSERT INTO trafic (n_train, n_ligne, jour) VALUES
(1, 1, 'Lundi'), (2, 2, 'Mardi'), (3, 3, 'Mercredi'), (4, 4, 'Jeudi'), (5, 5, 'Vendredi'),
(6, 6, 'Samedi'), (7, 7, 'Dimanche'), (8, 8, 'Lundi'), (9, 9, 'Mardi'), (10, 10, 'Mercredi'),
(11, 11, 'Jeudi'), (12, 12, 'Vendredi'), (13, 13, 'Samedi'), (14, 14, 'Dimanche'), (15, 15, 'Lundi'),
(16, 16, 'Mardi'), (17, 17, 'Mercredi'), (18, 18, 'Jeudi'), (19, 19, 'Vendredi'), (20, 20, 'Samedi'),
(21, 21, 'Dimanche'), (22, 22, 'Lundi'), (23, 23, 'Mardi'), (24, 24, 'Mercredi'), (25, 25, 'Jeudi');

INSERT INTO transport (client, gare_origine, gare_destination, n_wagon, type_marchandise, poids_marchandise, date_chargement) VALUES
('Client 1', 'Tana', 'Fianar', 1, 'Riz', 500.5, '2026-01-01'),
('Client 2', 'Fianar', 'Toamasina', 2, 'Mais', 600.0, '2026-01-02'),
('Client 3', 'Toamasina', 'Mahajanga', 3, 'Bois', 700.5, '2026-01-03'),
('Client 4', 'Mahajanga', 'Toliara', 4, 'Coton', 800.0, '2026-01-04'),
('Client 5', 'Toliara', 'Antsiranana', 5, 'Minerai', 900.5, '2026-01-05'),
('Client 6', 'Antsiranana', 'Antsirabe', 6, 'Legume', 400.0, '2026-01-06'),
('Client 7', 'Antsirabe', 'Tana', 7, 'Fruit', 450.5, '2026-01-07'),
('Client 8', 'Tana', 'Toamasina', 8, 'Textile', 550.0, '2026-01-08'),
('Client 9', 'Fianar', 'Mahajanga', 9, 'Cuir', 650.5, '2026-01-09'),
('Client 10', 'Toamasina', 'Toliara', 10, 'Metal', 750.0, '2026-01-10'),
('Client 11', 'Mahajanga', 'Antsiranana', 11, 'Plastique', 850.5, '2026-01-11'),
('Client 12', 'Toliara', 'Antsirabe', 12, 'Verre', 950.0, '2026-01-12'),
('Client 13', 'Antsiranana', 'Tana', 13, 'Papier', 350.5, '2026-01-13'),
('Client 14', 'Antsirabe', 'Fianar', 14, 'Chimie', 480.0, '2026-01-14'),
('Client 15', 'Tana', 'Mahajanga', 15, 'Electrique', 520.5, '2026-01-15'),
('Client 16', 'Fianar', 'Toliara', 16, 'Machine', 680.0, '2026-01-16'),
('Client 17', 'Toamasina', 'Antsiranana', 17, 'Outil', 720.5, '2026-01-17'),
('Client 18', 'Mahajanga', 'Antsirabe', 18, 'Piece', 880.0, '2026-01-18'),
('Client 19', 'Toliara', 'Tana', 19, 'Moteur', 920.5, '2026-01-19'),
('Client 20', 'Antsiranana', 'Fianar', 20, 'Pompe', 380.0, '2026-01-20'),
('Client 21', 'Antsirabe', 'Toamasina', 21, 'Valve', 420.5, '2026-01-21'),
('Client 22', 'Tana', 'Toliara', 22, 'Tube', 580.0, '2026-01-22'),
('Client 23', 'Fianar', 'Antsiranana', 23, 'Cable', 620.5, '2026-01-23'),
('Client 24', 'Toamasina', 'Antsirabe', 24, 'Fil', 780.0, '2026-01-24'),
('Client 25', 'Mahajanga', 'Tana', 25, 'Barre', 820.5, '2026-01-25');

SELECT * FROM wagon;
SELECT * FROM train;
SELECT * FROM ligne;
SELECT * FROM reseau;
SELECT * FROM trafic;
SELECT * FROM transport;

SELECT n_wagon, type_wagon, capacite FROM wagon;
SELECT n_train, n_wagon FROM train;
SELECT n_ligne, rang, gare FROM ligne;
SELECT gare_origine, gare_destination, n_ligne FROM reseau;
SELECT n_train, n_ligne, jour FROM trafic;
SELECT client, type_marchandise, poids_marchandise FROM transport;

ALTER TABLE wagon ADD COLUMN couleur VARCHAR(20);
DESCRIBE wagon;
ALTER TABLE train MODIFY n_wagon SMALLINT UNSIGNED NOT NULL;
DESCRIBE train;
ALTER TABLE ligne ADD COLUMN distance_km INT;
DESCRIBE ligne;
ALTER TABLE reseau ADD COLUMN temps_trajet TIME;
DESCRIBE reseau;
ALTER TABLE trafic MODIFY jour VARCHAR(20) NOT NULL;
DESCRIBE trafic;
ALTER TABLE transport ADD COLUMN statut_transport VARCHAR(20) DEFAULT 'En transit';
DESCRIBE transport;

SELECT * FROM wagon;
SELECT * FROM train;
SELECT * FROM ligne;
SELECT * FROM reseau;
SELECT * FROM trafic;
SELECT * FROM transport;