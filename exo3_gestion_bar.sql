CREATE DATABASE gestion_bar;
USE gestion_bar;

CREATE TABLE boisson (
  n_bois INT(3) NOT NULL,
  origine CHAR(60) NOT NULL,
  date_fab DATE,
  concentration DECIMAL(5,2),
  PRIMARY KEY (n_bois)
);

CREATE TABLE buveur (
  n_buv INT(3) NOT NULL,
  nom CHAR(80) NOT NULL,
  adresse CHAR(100),
  PRIMARY KEY (n_buv)
);

CREATE TABLE bus (
  n_buv INT(3) NOT NULL,
  n_bois INT(3) NOT NULL,
  quantite INT NOT NULL,
  PRIMARY KEY (n_buv),
  FOREIGN KEY (n_buv) REFERENCES buveur(n_buv),
  FOREIGN KEY (n_bois) REFERENCES boisson(n_bois)
);

SHOW TABLES;
DESCRIBE boisson;
DESCRIBE buveur;
DESCRIBE bus;

INSERT INTO boisson (n_bois, origine, date_fab, concentration) VALUES
(1, 'Locale', '2025-12-01', 5.5),
(2, 'Import', '2025-12-02', 6.0),
(3, 'Locale', '2025-12-03', 4.5),
(4, 'Import', '2025-12-04', 7.0),
(5, 'Locale', '2025-12-05', 5.0),
(6, 'Import', '2025-12-06', 6.5),
(7, 'Locale', '2025-12-07', 4.0),
(8, 'Import', '2025-12-08', 7.5),
(9, 'Locale', '2025-12-09', 5.5),
(10, 'Import', '2025-12-10', 6.0),
(11, 'Locale', '2025-12-11', 4.5),
(12, 'Import', '2025-12-12', 7.0),
(13, 'Locale', '2025-12-13', 5.0),
(14, 'Import', '2025-12-14', 6.5),
(15, 'Locale', '2025-12-15', 4.0),
(16, 'Import', '2025-12-16', 7.5),
(17, 'Locale', '2025-12-17', 5.5),
(18, 'Import', '2025-12-18', 6.0),
(19, 'Locale', '2025-12-19', 4.5),
(20, 'Import', '2025-12-20', 7.0),
(21, 'Locale', '2025-12-21', 5.0),
(22, 'Import', '2025-12-22', 6.5),
(23, 'Locale', '2025-12-23', 4.0),
(24, 'Import', '2025-12-24', 7.5),
(25, 'Locale', '2025-12-25', 5.5);

INSERT INTO buveur (n_buv, nom, adresse) VALUES
(1, 'Buveur 1', 'Adresse 1'),
(2, 'Buveur 2', 'Adresse 2'),
(3, 'Buveur 3', 'Adresse 3'),
(4, 'Buveur 4', 'Adresse 4'),
(5, 'Buveur 5', 'Adresse 5'),
(6, 'Buveur 6', 'Adresse 6'),
(7, 'Buveur 7', 'Adresse 7'),
(8, 'Buveur 8', 'Adresse 8'),
(9, 'Buveur 9', 'Adresse 9'),
(10, 'Buveur 10', 'Adresse 10'),
(11, 'Buveur 11', 'Adresse 11'),
(12, 'Buveur 12', 'Adresse 12'),
(13, 'Buveur 13', 'Adresse 13'),
(14, 'Buveur 14', 'Adresse 14'),
(15, 'Buveur 15', 'Adresse 15'),
(16, 'Buveur 16', 'Adresse 16'),
(17, 'Buveur 17', 'Adresse 17'),
(18, 'Buveur 18', 'Adresse 18'),
(19, 'Buveur 19', 'Adresse 19'),
(20, 'Buveur 20', 'Adresse 20'),
(21, 'Buveur 21', 'Adresse 21'),
(22, 'Buveur 22', 'Adresse 22'),
(23, 'Buveur 23', 'Adresse 23'),
(24, 'Buveur 24', 'Adresse 24'),
(25, 'Buveur 25', 'Adresse 25');

INSERT INTO bus (n_buv, n_bois, quantite) VALUES
(1, 1, 2),
(2, 2, 3),
(3, 3, 1),
(4, 4, 4),
(5, 5, 2),
(6, 6, 3),
(7, 7, 1),
(8, 8, 4),
(9, 9, 2),
(10, 10, 3),
(11, 11, 1),
(12, 12, 4),
(13, 13, 2),
(14, 14, 3),
(15, 15, 1),
(16, 16, 4),
(17, 17, 2),
(18, 18, 3),
(19, 19, 1),
(20, 20, 4),
(21, 21, 2),
(22, 22, 3),
(23, 23, 1),
(24, 24, 4),
(25, 25, 2);

SELECT * FROM boisson;
SELECT * FROM buveur;
SELECT * FROM bus;

SELECT n_bois, origine, concentration FROM boisson;
SELECT n_buv, nom FROM buveur;
SELECT n_buv, n_bois, quantite FROM bus;

ALTER TABLE boisson ADD COLUMN prix_vente DECIMAL(10,2);
DESCRIBE boisson;
ALTER TABLE buveur ADD COLUMN tel_buv VARCHAR(20);
DESCRIBE buveur;
ALTER TABLE bus MODIFY quantite SMALLINT UNSIGNED NOT NULL;
DESCRIBE bus;

SELECT * FROM boisson;
SELECT * FROM buveur;
SELECT * FROM bus;