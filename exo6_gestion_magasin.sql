CREATE DATABASE gestion_magasin;
USE gestion_magasin;

CREATE TABLE client (
  id_cl INT(3) NOT NULL,
  nom CHAR(80) NOT NULL,
  adresse CHAR(100),
  code_post CHAR(10),
  ville CHAR(60),
  tel VARCHAR(20),
  PRIMARY KEY (id_cl)
);

CREATE TABLE vendeur (
  id_vend INT(3) NOT NULL,
  nom_vend CHAR(80) NOT NULL,
  quantite INT,
  salaire DECIMAL(10,2),
  PRIMARY KEY (id_vend)
);

CREATE TABLE article (
  id_art INT(3) NOT NULL,
  designation CHAR(80) NOT NULL,
  prix_unit DECIMAL(10,2),
  qte_stock INT,
  PRIMARY KEY (id_art)
);

CREATE TABLE commande (
  n_cde INT(3) NOT NULL,
  id_cl INT(3) NOT NULL,
  id_vend INT(3) NOT NULL,
  date_cde DATE NOT NULL,
  PRIMARY KEY (n_cde),
  FOREIGN KEY (id_cl) REFERENCES client(id_cl),
  FOREIGN KEY (id_vend) REFERENCES vendeur(id_vend)
);

CREATE TABLE ligne_cde (
  n_cde INT(3) NOT NULL,
  n_ligne INT(3) NOT NULL,
  id_art INT(3) NOT NULL,
  qte_cde INT NOT NULL,
  PRIMARY KEY (n_cde),
  FOREIGN KEY (n_cde) REFERENCES commande(n_cde),
  FOREIGN KEY (id_art) REFERENCES article(id_art)
);

SHOW TABLES;
DESCRIBE client;
DESCRIBE vendeur;
DESCRIBE article;
DESCRIBE commande;
DESCRIBE ligne_cde;

INSERT INTO client (id_cl, nom, adresse, code_post, ville, tel) VALUES
(1, 'Client 1', 'Adresse 1', '101', 'Tana', '0340000001'),
(2, 'Client 2', 'Adresse 2', '102', 'Fianar', '0340000002'),
(3, 'Client 3', 'Adresse 3', '103', 'Toamasina', '0340000003'),
(4, 'Client 4', 'Adresse 4', '104', 'Mahajanga', '0340000004'),
(5, 'Client 5', 'Adresse 5', '105', 'Toliara', '0340000005'),
(6, 'Client 6', 'Adresse 6', '106', 'Antsiranana', '0340000006'),
(7, 'Client 7', 'Adresse 7', '107', 'Antsirabe', '0340000007'),
(8, 'Client 8', 'Adresse 8', '108', 'Tana', '0340000008'),
(9, 'Client 9', 'Adresse 9', '109', 'Fianar', '0340000009'),
(10, 'Client 10', 'Adresse 10', '110', 'Toamasina', '0340000010'),
(11, 'Client 11', 'Adresse 11', '111', 'Mahajanga', '0340000011'),
(12, 'Client 12', 'Adresse 12', '112', 'Toliara', '0340000012'),
(13, 'Client 13', 'Adresse 13', '113', 'Antsiranana', '0340000013'),
(14, 'Client 14', 'Adresse 14', '114', 'Antsirabe', '0340000014'),
(15, 'Client 15', 'Adresse 15', '115', 'Tana', '0340000015'),
(16, 'Client 16', 'Adresse 16', '116', 'Fianar', '0340000016'),
(17, 'Client 17', 'Adresse 17', '117', 'Toamasina', '0340000017'),
(18, 'Client 18', 'Adresse 18', '118', 'Mahajanga', '0340000018'),
(19, 'Client 19', 'Adresse 19', '119', 'Toliara', '0340000019'),
(20, 'Client 20', 'Adresse 20', '120', 'Antsiranana', '0340000020'),
(21, 'Client 21', 'Adresse 21', '121', 'Antsirabe', '0340000021'),
(22, 'Client 22', 'Adresse 22', '122', 'Tana', '0340000022'),
(23, 'Client 23', 'Adresse 23', '123', 'Fianar', '0340000023'),
(24, 'Client 24', 'Adresse 24', '124', 'Toamasina', '0340000024'),
(25, 'Client 25', 'Adresse 25', '125', 'Mahajanga', '0340000025');

INSERT INTO vendeur (id_vend, nom_vend, quantite, salaire) VALUES
(1, 'Vendeur 1', 100, 1000000.00),
(2, 'Vendeur 2', 110, 1100000.00),
(3, 'Vendeur 3', 120, 1200000.00),
(4, 'Vendeur 4', 130, 1300000.00),
(5, 'Vendeur 5', 140, 1400000.00),
(6, 'Vendeur 6', 150, 1500000.00),
(7, 'Vendeur 7', 160, 1600000.00),
(8, 'Vendeur 8', 170, 1700000.00),
(9, 'Vendeur 9', 180, 1800000.00),
(10, 'Vendeur 10', 190, 1900000.00),
(11, 'Vendeur 11', 200, 2000000.00),
(12, 'Vendeur 12', 210, 2100000.00),
(13, 'Vendeur 13', 220, 2200000.00),
(14, 'Vendeur 14', 230, 2300000.00),
(15, 'Vendeur 15', 240, 2400000.00),
(16, 'Vendeur 16', 250, 2500000.00),
(17, 'Vendeur 17', 260, 2600000.00),
(18, 'Vendeur 18', 270, 2700000.00),
(19, 'Vendeur 19', 280, 2800000.00),
(20, 'Vendeur 20', 290, 2900000.00),
(21, 'Vendeur 21', 300, 3000000.00),
(22, 'Vendeur 22', 310, 3100000.00),
(23, 'Vendeur 23', 320, 3200000.00),
(24, 'Vendeur 24', 330, 3300000.00),
(25, 'Vendeur 25', 340, 3400000.00);

INSERT INTO article (id_art, designation, prix_unit, qte_stock) VALUES
(1, 'Article 1', 1000.00, 10),
(2, 'Article 2', 1100.00, 11),
(3, 'Article 3', 1200.00, 12),
(4, 'Article 4', 1300.00, 13),
(5, 'Article 5', 1400.00, 14),
(6, 'Article 6', 1500.00, 15),
(7, 'Article 7', 1600.00, 16),
(8, 'Article 8', 1700.00, 17),
(9, 'Article 9', 1800.00, 18),
(10, 'Article 10', 1900.00, 19),
(11, 'Article 11', 2000.00, 20),
(12, 'Article 12', 2100.00, 21),
(13, 'Article 13', 2200.00, 22),
(14, 'Article 14', 2300.00, 23),
(15, 'Article 15', 2400.00, 24),
(16, 'Article 16', 2500.00, 25),
(17, 'Article 17', 2600.00, 26),
(18, 'Article 18', 2700.00, 27),
(19, 'Article 19', 2800.00, 28),
(20, 'Article 20', 2900.00, 29),
(21, 'Article 21', 3000.00, 30),
(22, 'Article 22', 3100.00, 31),
(23, 'Article 23', 3200.00, 32),
(24, 'Article 24', 3300.00, 33),
(25, 'Article 25', 3400.00, 34);

INSERT INTO commande (n_cde, id_cl, id_vend, date_cde) VALUES
(1, 1, 1, '2026-01-01'),
(2, 2, 2, '2026-01-02'),
(3, 3, 3, '2026-01-03'),
(4, 4, 4, '2026-01-04'),
(5, 5, 5, '2026-01-05'),
(6, 6, 6, '2026-01-06'),
(7, 7, 7, '2026-01-07'),
(8, 8, 8, '2026-01-08'),
(9, 9, 9, '2026-01-09'),
(10, 10, 10, '2026-01-10'),
(11, 11, 11, '2026-01-11'),
(12, 12, 12, '2026-01-12'),
(13, 13, 13, '2026-01-13'),
(14, 14, 14, '2026-01-14'),
(15, 15, 15, '2026-01-15'),
(16, 16, 16, '2026-01-16'),
(17, 17, 17, '2026-01-17'),
(18, 18, 18, '2026-01-18'),
(19, 19, 19, '2026-01-19'),
(20, 20, 20, '2026-01-20'),
(21, 21, 21, '2026-01-21'),
(22, 22, 22, '2026-01-22'),
(23, 23, 23, '2026-01-23'),
(24, 24, 24, '2026-01-24'),
(25, 25, 25, '2026-01-25');

INSERT INTO ligne_cde (n_cde, n_ligne, id_art, qte_cde) VALUES
(1, 1, 1, 1),
(2, 1, 2, 2),
(3, 1, 3, 3),
(4, 1, 4, 4),
(5, 1, 5, 5),
(6, 1, 6, 6),
(7, 1, 7, 7),
(8, 1, 8, 8),
(9, 1, 9, 9),
(10, 1, 10, 10),
(11, 1, 11, 11),
(12, 1, 12, 12),
(13, 1, 13, 13),
(14, 1, 14, 14),
(15, 1, 15, 15),
(16, 1, 16, 16),
(17, 1, 17, 17),
(18, 1, 18, 18),
(19, 1, 19, 19),
(20, 1, 20, 20),
(21, 1, 21, 21),
(22, 1, 22, 22),
(23, 1, 23, 23),
(24, 1, 24, 24),
(25, 1, 25, 25);

SELECT * FROM client;
SELECT * FROM vendeur;
SELECT * FROM article;
SELECT * FROM commande;
SELECT * FROM ligne_cde;

SELECT id_cl, nom, ville FROM client;
SELECT id_vend, nom_vend, salaire FROM vendeur;
SELECT id_art, designation, prix_unit FROM article;
SELECT n_cde, date_cde FROM commande;
SELECT n_cde, n_ligne, qte_cde FROM ligne_cde;

ALTER TABLE client ADD COLUMN email_cl VARCHAR(100);
DESCRIBE client;
ALTER TABLE vendeur MODIFY quantite SMALLINT UNSIGNED NOT NULL;
DESCRIBE vendeur;
ALTER TABLE article ADD COLUMN categorie VARCHAR(40);
DESCRIBE article;
ALTER TABLE commande ADD COLUMN statut_cde VARCHAR(20) DEFAULT 'En cours';
DESCRIBE commande;
ALTER TABLE ligne_cde MODIFY qte_cde SMALLINT UNSIGNED NOT NULL;
DESCRIBE ligne_cde;

SELECT * FROM client;
SELECT * FROM vendeur;
SELECT * FROM article;
SELECT * FROM commande;
SELECT * FROM ligne_cde;