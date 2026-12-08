
CREATE DATABASE gestion_commandes;
USE gestion_commandes;


CREATE TABLE client (
  n_cl INT(3) NOT NULL,
  nom_cl CHAR(80) NOT NULL,
  adresse_cl CHAR(100),
  PRIMARY KEY (n_cl)
);

CREATE TABLE fournisseur (
  n_four INT(3) NOT NULL,
  nom_four CHAR(80) NOT NULL,
  adresse_four CHAR(100),
  PRIMARY KEY (n_four)
);

CREATE TABLE article (
  n_art INT(3) NOT NULL,
  nom_art CHAR(60) NOT NULL,
  prix_achat_art INT NOT NULL,
  prix_vente_art INT NOT NULL,
  poids_art DECIMAL(6,2),
  coul_art CHAR(20),
  PRIMARY KEY (n_art)
);

CREATE TABLE commande (
  n_cde INT(3) NOT NULL,
  n_cl INT(3) NOT NULL,
  date_cde DATE NOT NULL,
  n_four INT NOT NULL,
  PRIMARY KEY (n_cde),
  FOREIGN KEY (n_cl) REFERENCES client(n_cl),
  FOREIGN KEY (n_four) REFERENCES fournisseur(n_four)
);

CREATE TABLE ligne_cde (
  n_cde INT(3) NOT NULL,
  n_ligne INT(3) NOT NULL,
  n_art INT(3) NOT NULL,
  qte_cde INT NOT NULL,
  PRIMARY KEY (n_cde),
  FOREIGN KEY (n_cde) REFERENCES commande (n_cde),
  FOREIGN KEY (n_art) REFERENCES article (n_art)
);

SHOW TABLES;
DESCRIBE client;
DESCRIBE fournisseur;
DESCRIBE article;
DESCRIBE commande;
DESCRIBE ligne_cde;

-- 5. INSERTION DE 25 ENREGISTREMENTS PAR TABLE
INSERT INTO client (n_cl, nom_cl, adresse_cl) VALUES
  (1, 'Hery Andriamanana', 'Lot 10 Isada'),
  (2, 'Mamy Ratsimbazafy', 'Lot 11 Tanambao'),
  (3, 'Faly Razafindrakoto', 'Lot 12 Ambalapaisa'),
  (4, 'Tiana Rakotomalala', 'Lot 13 Antarandolo'),
  (5, 'Lalaina Ravelojaona', 'Lot 14 Andrainjato'),
  (6, 'Voahangy Rabemananjara', 'Lot 15 Ankofafa'),
  (7, 'Rado Andrianjafy', 'Lot 16 Alasora'),
  (8, 'Niry Rasolofo', 'Lot 17 Ampasambazaha'),
  (9, 'Fanja Ramanantsoa', 'Lot 18 Antsirabe'),
  (10, 'Tsiory Rafanomezantsoa', 'Lot 19 Ivory'),
  (11, 'Aina Raharimanana', 'Lot 20 Ambohimandroso'),
  (12, 'Miora Randriamampionona', 'Lot 21 Ankaditoho'),
  (13, 'Toky Rakotonirina', 'Lot 22 Andranomena'),
  (14, 'Rova Razanamahefa', 'Lot 23 Itaosy'),
  (15, 'Santatra Ratsiraka', 'Lot 24 Analakely'),
  (16, 'Haja Rajaonarivelo', 'Lot 25 Ambohijatovo'),
  (17, 'Njaka Andriantsoa', 'Lot 26 Ankorondrano'),
  (18, 'Ony Rakotovao', 'Lot 27 Ambanidia'),
  (19, 'Soa Ralaimongo', 'Lot 28 Tsaramasay'),
  (20, 'Zo Randrianasolo', 'Lot 29 Mahamasina'),
  (21, 'Mialy Rasamoely', 'Lot 30 Behoririka'),
  (22, 'Fidy Razafimahatratra', 'Lot 31 Antanimena'),
  (23, 'Andry Rakotoarisoa', 'Lot 32 Anosy'),
  (24, 'Bako Randrianarivo', 'Lot 33 Isotry'),
  (25, 'Hanta Rasoamanana', 'Lot 34 Ampefiloha');

INSERT INTO fournisseur (n_four, nom_four, adresse_four) VALUES
  (1, 'Mada Import', 'BP 100 Antananarivo'),
  (2, 'Tana Import', 'BP 103 Fianarantsoa'),
  (3, 'Fianar Import', 'BP 106 Toamasina'),
  (4, 'Sakalava Import', 'BP 109 Mahajanga'),
  (5, 'Betsileo Import', 'BP 112 Toliara'),
  (6, 'Antsirabe Import', 'BP 115 Antsiranana'),
  (7, 'Toamasina Import', 'BP 118 Antsirabe'),
  (8, 'Mahajanga Import', 'BP 121 Antananarivo'),
  (9, 'Toliara Import', 'BP 124 Fianarantsoa'),
  (10, 'Antsiranana Import', 'BP 127 Toamasina'),
  (11, 'Mada Distribution', 'BP 130 Mahajanga'),
  (12, 'Tana Distribution', 'BP 133 Toliara'),
  (13, 'Fianar Distribution', 'BP 136 Antsiranana'),
  (14, 'Sakalava Distribution', 'BP 139 Antsirabe'),
  (15, 'Betsileo Distribution', 'BP 142 Antananarivo'),
  (16, 'Antsirabe Distribution', 'BP 145 Fianarantsoa'),
  (17, 'Toamasina Distribution', 'BP 148 Toamasina'),
  (18, 'Mahajanga Distribution', 'BP 151 Mahajanga'),
  (19, 'Toliara Distribution', 'BP 154 Toliara'),
  (20, 'Antsiranana Distribution', 'BP 157 Antsiranana'),
  (21, 'Mada Commerce', 'BP 160 Antsirabe'),
  (22, 'Tana Commerce', 'BP 163 Antananarivo'),
  (23, 'Fianar Commerce', 'BP 166 Fianarantsoa'),
  (24, 'Sakalava Commerce', 'BP 169 Toamasina'),
  (25, 'Betsileo Commerce', 'BP 172 Mahajanga');

INSERT INTO article (n_art, nom_art, prix_achat_art, prix_vente_art, poids_art, coul_art) VALUES
  (1, 'Chaise', 5000, 6500, 1.5, 'Rouge'),
  (2, 'Table', 7500, 9800, 3.2, 'Bleu'),
  (3, 'Armoire', 10000, 13000, 4.9, 'Vert'),
  (4, 'Lit', 12500, 16200, 6.6, 'Jaune'),
  (5, 'Bureau', 15000, 19500, 8.3, 'Noir'),
  (6, 'Etagere', 17500, 22800, 10.0, 'Blanc'),
  (7, 'Canape', 20000, 26000, 11.7, 'Marron'),
  (8, 'Lampe', 22500, 29200, 13.4, 'Gris'),
  (9, 'Ventilateur', 25000, 32500, 15.1, 'Orange'),
  (10, 'Fer a repasser', 27500, 35800, 16.8, 'Violet'),
  (11, 'Bouilloire', 30000, 39000, 18.5, 'Rouge'),
  (12, 'Casserole', 32500, 42200, 20.2, 'Bleu'),
  (13, 'Marmite', 35000, 45500, 21.9, 'Vert'),
  (14, 'Seau', 37500, 48800, 23.6, 'Jaune'),
  (15, 'Bassine', 40000, 52000, 25.3, 'Noir'),
  (16, 'Natte', 42500, 55200, 2.0, 'Blanc'),
  (17, 'Couverture', 45000, 58500, 3.7, 'Marron'),
  (18, 'Oreiller', 47500, 61800, 5.4, 'Gris'),
  (19, 'Miroir', 50000, 65000, 7.1, 'Orange'),
  (20, 'Horloge', 52500, 68200, 8.8, 'Violet'),
  (21, 'Tabouret', 55000, 71500, 10.5, 'Rouge'),
  (22, 'Commode', 57500, 74800, 12.2, 'Bleu'),
  (23, 'Parasol', 60000, 78000, 13.9, 'Vert'),
  (24, 'Panier', 62500, 81200, 15.6, 'Jaune'),
  (25, 'Valise', 65000, 84500, 17.3, 'Noir');

INSERT INTO commande (n_cde, n_cl, date_cde, n_four) VALUES
  (1, 1, '2026-03-01', 1),
  (2, 5, '2026-03-06', 4),
  (3, 9, '2026-03-11', 7),
  (4, 13, '2026-03-16', 10),
  (5, 17, '2026-03-21', 13),
  (6, 21, '2026-03-26', 16),
  (7, 25, '2026-03-31', 19),
  (8, 4, '2026-04-05', 22),
  (9, 8, '2026-04-10', 25),
  (10, 12, '2026-04-15', 3),
  (11, 16, '2026-04-20', 6),
  (12, 20, '2026-04-25', 9),
  (13, 24, '2026-04-30', 12),
  (14, 3, '2026-05-05', 15),
  (15, 7, '2026-05-10', 18),
  (16, 11, '2026-05-15', 21),
  (17, 15, '2026-05-20', 24),
  (18, 19, '2026-05-25', 2),
  (19, 23, '2026-05-30', 5),
  (20, 2, '2026-06-04', 8),
  (21, 6, '2026-06-09', 11),
  (22, 10, '2026-06-14', 14),
  (23, 14, '2026-06-19', 17),
  (24, 18, '2026-06-24', 20),
  (25, 22, '2026-06-29', 23);

INSERT INTO ligne_cde (n_cde, n_ligne, n_art, qte_cde) VALUES
  (1, 1, 1, 1),
  (2, 1, 5, 6),
  (3, 1, 9, 11),
  (4, 1, 13, 16),
  (5, 1, 17, 1),
  (6, 1, 21, 6),
  (7, 1, 25, 11),
  (8, 1, 4, 16),
  (9, 1, 8, 1),
  (10, 1, 12, 6),
  (11, 1, 16, 11),
  (12, 1, 20, 16),
  (13, 1, 24, 1),
  (14, 1, 3, 6),
  (15, 1, 7, 11),
  (6, 2, 11, 16),
  (7, 2, 15, 1),
  (8, 2, 19, 6),
  (9, 2, 23, 11),
  (10, 2, 2, 16),
  (11, 2, 6, 1),
  (12, 2, 10, 6),
  (13, 2, 14, 11),
  (14, 2, 18, 16),
  (15, 2, 22, 1);


SELECT * FROM client;
SELECT * FROM fournisseur;
SELECT * FROM article;
SELECT * FROM commande;
SELECT * FROM ligne_cde;

SELECT n_cl, nom_cl FROM client;
SELECT n_four, nom_four FROM fournisseur;
SELECT n_art, nom_art, prix_vente_art FROM article;
SELECT n_cde, date_cde FROM commande;
SELECT n_cde, n_ligne, qte_cde FROM ligne_cde;


ALTER TABLE client ADD COLUMN tel_cl VARCHAR(20);
DESCRIBE client;
ALTER TABLE fournisseur ADD COLUMN email_four VARCHAR(100);
DESCRIBE fournisseur;
ALTER TABLE article MODIFY coul_art VARCHAR(30) NOT NULL;
DESCRIBE article;
ALTER TABLE commande ADD COLUMN statut_cde VARCHAR(20) DEFAULT 'En cours';
DESCRIBE commande;
ALTER TABLE ligne_cde MODIFY qte_cde SMALLINT UNSIGNED NOT NULL;
DESCRIBE ligne_cde;


SELECT * FROM client;
SELECT * FROM fournisseur;
SELECT * FROM article;
SELECT * FROM commande;
SELECT * FROM ligne_cde;