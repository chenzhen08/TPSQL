CREATE DATABASE gestion_universite;
USE gestion_universite;

CREATE TABLE faculte (
  nom_fac CHAR(80) NOT NULL,
  localite CHAR(60),
  recteur CHAR(80),
  PRIMARY KEY (nom_fac)
);

CREATE TABLE etudiant (
  nom_etud CHAR(80) NOT NULL,
  age_etud INT(3),
  ville CHAR(60),
  PRIMARY KEY (nom_etud)
);

CREATE TABLE enseignant (
  nom_ens CHAR(80) NOT NULL,
  age_ens INT(3),
  nom_fac CHAR(80),
  grade CHAR(40),
  salaire DECIMAL(10,2),
  PRIMARY KEY (nom_ens),
  FOREIGN KEY (nom_fac) REFERENCES faculte(nom_fac)
);

CREATE TABLE affectation (
  nom_et CHAR(80) NOT NULL,
  groupe CHAR(20),
  PRIMARY KEY (nom_et),
  FOREIGN KEY (nom_et) REFERENCES etudiant(nom_etud)
);

CREATE TABLE emploi_temps (
  nom_ens CHAR(80) NOT NULL,
  groupe CHAR(20),
  matiere CHAR(60),
  salle CHAR(20),
  jour CHAR(20),
  heure TIME,
  activite_pedag CHAR(40),
  PRIMARY KEY (nom_ens),
  FOREIGN KEY (nom_ens) REFERENCES enseignant(nom_ens)
);

SHOW TABLES;
DESCRIBE faculte;
DESCRIBE etudiant;
DESCRIBE enseignant;
DESCRIBE affectation;
DESCRIBE emploi_temps;

INSERT INTO faculte (nom_fac, localite, recteur) VALUES
('Faculte 1', 'Tana', 'Recteur 1'),
('Faculte 2', 'Fianar', 'Recteur 2'),
('Faculte 3', 'Toamasina', 'Recteur 3'),
('Faculte 4', 'Mahajanga', 'Recteur 4'),
('Faculte 5', 'Toliara', 'Recteur 5'),
('Faculte 6', 'Antsiranana', 'Recteur 6'),
('Faculte 7', 'Antsirabe', 'Recteur 7'),
('Faculte 8', 'Tana', 'Recteur 8'),
('Faculte 9', 'Fianar', 'Recteur 9'),
('Faculte 10', 'Toamasina', 'Recteur 10'),
('Faculte 11', 'Mahajanga', 'Recteur 11'),
('Faculte 12', 'Toliara', 'Recteur 12'),
('Faculte 13', 'Antsiranana', 'Recteur 13'),
('Faculte 14', 'Antsirabe', 'Recteur 14'),
('Faculte 15', 'Tana', 'Recteur 15'),
('Faculte 16', 'Fianar', 'Recteur 16'),
('Faculte 17', 'Toamasina', 'Recteur 17'),
('Faculte 18', 'Mahajanga', 'Recteur 18'),
('Faculte 19', 'Toliara', 'Recteur 19'),
('Faculte 20', 'Antsiranana', 'Recteur 20'),
('Faculte 21', 'Antsirabe', 'Recteur 21'),
('Faculte 22', 'Tana', 'Recteur 22'),
('Faculte 23', 'Fianar', 'Recteur 23'),
('Faculte 24', 'Toamasina', 'Recteur 24'),
('Faculte 25', 'Mahajanga', 'Recteur 25');

INSERT INTO etudiant (nom_etud, age_etud, ville) VALUES
('Etud 1', 20, 'Tana'),
('Etud 2', 21, 'Fianar'),
('Etud 3', 22, 'Toamasina'),
('Etud 4', 20, 'Mahajanga'),
('Etud 5', 23, 'Toliara'),
('Etud 6', 21, 'Antsiranana'),
('Etud 7', 22, 'Antsirabe'),
('Etud 8', 20, 'Tana'),
('Etud 9', 24, 'Fianar'),
('Etud 10', 21, 'Toamasina'),
('Etud 11', 22, 'Mahajanga'),
('Etud 12', 20, 'Toliara'),
('Etud 13', 23, 'Antsiranana'),
('Etud 14', 21, 'Antsirabe'),
('Etud 15', 22, 'Tana'),
('Etud 16', 20, 'Fianar'),
('Etud 17', 24, 'Toamasina'),
('Etud 18', 21, 'Mahajanga'),
('Etud 19', 22, 'Toliara'),
('Etud 20', 20, 'Antsiranana'),
('Etud 21', 23, 'Antsirabe'),
('Etud 22', 21, 'Tana'),
('Etud 23', 22, 'Fianar'),
('Etud 24', 20, 'Toamasina'),
('Etud 25', 24, 'Mahajanga');

INSERT INTO enseignant (nom_ens, age_ens, nom_fac, grade, salaire) VALUES
('Ens 1', 45, 'Faculte 1', 'Prof', 2000000.00),
('Ens 2', 40, 'Faculte 2', 'Maitre', 1800000.00),
('Ens 3', 50, 'Faculte 3', 'Prof', 2200000.00),
('Ens 4', 38, 'Faculte 4', 'Maitre', 1700000.00),
('Ens 5', 42, 'Faculte 5', 'Prof', 2100000.00),
('Ens 6', 48, 'Faculte 6', 'Maitre', 1900000.00),
('Ens 7', 35, 'Faculte 7', 'Prof', 2050000.00),
('Ens 8', 46, 'Faculte 8', 'Maitre', 1850000.00),
('Ens 9', 41, 'Faculte 9', 'Prof', 2150000.00),
('Ens 10', 39, 'Faculte 10', 'Maitre', 1750000.00),
('Ens 11', 47, 'Faculte 11', 'Prof', 2250000.00),
('Ens 12', 43, 'Faculte 12', 'Maitre', 1950000.00),
('Ens 13', 36, 'Faculte 13', 'Prof', 2000000.00),
('Ens 14', 44, 'Faculte 14', 'Maitre', 1800000.00),
('Ens 15', 49, 'Faculte 15', 'Prof', 2300000.00),
('Ens 16', 37, 'Faculte 16', 'Maitre', 1700000.00),
('Ens 17', 51, 'Faculte 17', 'Prof', 2400000.00),
('Ens 18', 40, 'Faculte 18', 'Maitre', 1850000.00),
('Ens 19', 45, 'Faculte 19', 'Prof', 2100000.00),
('Ens 20', 38, 'Faculte 20', 'Maitre', 1750000.00),
('Ens 21', 42, 'Faculte 21', 'Prof', 2200000.00),
('Ens 22', 48, 'Faculte 22', 'Maitre', 1900000.00),
('Ens 23', 35, 'Faculte 23', 'Prof', 2050000.00),
('Ens 24', 46, 'Faculte 24', 'Maitre', 1850000.00),
('Ens 25', 41, 'Faculte 25', 'Prof', 2150000.00);

INSERT INTO affectation (nom_et, groupe) VALUES
('Etud 1', 'Groupe 1'),
('Etud 2', 'Groupe 2'),
('Etud 3', 'Groupe 3'),
('Etud 4', 'Groupe 4'),
('Etud 5', 'Groupe 5'),
('Etud 6', 'Groupe 6'),
('Etud 7', 'Groupe 7'),
('Etud 8', 'Groupe 8'),
('Etud 9', 'Groupe 9'),
('Etud 10', 'Groupe 10'),
('Etud 11', 'Groupe 11'),
('Etud 12', 'Groupe 12'),
('Etud 13', 'Groupe 13'),
('Etud 14', 'Groupe 14'),
('Etud 15', 'Groupe 15'),
('Etud 16', 'Groupe 16'),
('Etud 17', 'Groupe 17'),
('Etud 18', 'Groupe 18'),
('Etud 19', 'Groupe 19'),
('Etud 20', 'Groupe 20'),
('Etud 21', 'Groupe 21'),
('Etud 22', 'Groupe 22'),
('Etud 23', 'Groupe 23'),
('Etud 24', 'Groupe 24'),
('Etud 25', 'Groupe 25');

INSERT INTO emploi_temps (nom_ens, groupe, matiere, salle, jour, heure, activite_pedag) VALUES
('Ens 1', 'Groupe 1', 'SQL', 'Salle 1', 'Lundi', '08:00:00', 'Cours'),
('Ens 2', 'Groupe 2', 'Web', 'Salle 2', 'Mardi', '09:00:00', 'TD'),
('Ens 3', 'Groupe 3', 'Data', 'Salle 3', 'Mercredi', '10:00:00', 'Cours'),
('Ens 4', 'Groupe 4', 'Reseau', 'Salle 4', 'Jeudi', '11:00:00', 'TP'),
('Ens 5', 'Groupe 5', 'Sys', 'Salle 5', 'Vendredi', '12:00:00', 'Cours'),
('Ens 6', 'Groupe 6', 'Secu', 'Salle 6', 'Samedi', '13:00:00', 'TD'),
('Ens 7', 'Groupe 7', 'IA', 'Salle 7', 'Dimanche', '14:00:00', 'Cours'),
('Ens 8', 'Groupe 8', 'Mobile', 'Salle 8', 'Lundi', '15:00:00', 'TP'),
('Ens 9', 'Groupe 9', 'Cloud', 'Salle 9', 'Mardi', '08:30:00', 'Cours'),
('Ens 10', 'Groupe 10', 'Dev', 'Salle 10', 'Mercredi', '09:30:00', 'TD'),
('Ens 11', 'Groupe 11', 'UX', 'Salle 11', 'Jeudi', '10:30:00', 'Cours'),
('Ens 12', 'Groupe 12', 'UI', 'Salle 12', 'Vendredi', '11:30:00', 'TP'),
('Ens 13', 'Groupe 13', 'SEO', 'Salle 13', 'Samedi', '12:30:00', 'Cours'),
('Ens 14', 'Groupe 14', 'SMO', 'Salle 14', 'Dimanche', '13:30:00', 'TD'),
('Ens 15', 'Groupe 15', 'Ads', 'Salle 15', 'Lundi', '14:30:00', 'Cours'),
('Ens 16', 'Groupe 16', 'CRM', 'Salle 16', 'Mardi', '15:30:00', 'TP'),
('Ens 17', 'Groupe 17', 'ERP', 'Salle 17', 'Mercredi', '08:00:00', 'Cours'),
('Ens 18', 'Groupe 18', 'BI', 'Salle 18', 'Jeudi', '09:00:00', 'TD'),
('Ens 19', 'Groupe 19', 'ML', 'Salle 19', 'Vendredi', '10:00:00', 'Cours'),
('Ens 20', 'Groupe 20', 'DL', 'Salle 20', 'Samedi', '11:00:00', 'TP'),
('Ens 21', 'Groupe 21', 'NLP', 'Salle 21', 'Dimanche', '12:00:00', 'Cours'),
('Ens 22', 'Groupe 22', 'CV', 'Salle 22', 'Lundi', '13:00:00', 'TD'),
('Ens 23', 'Groupe 23', 'AR', 'Salle 23', 'Mardi', '14:00:00', 'Cours'),
('Ens 24', 'Groupe 24', 'VR', 'Salle 24', 'Mercredi', '15:00:00', 'TP'),
('Ens 25', 'Groupe 25', 'IoT', 'Salle 25', 'Jeudi', '16:00:00', 'Cours');

SELECT * FROM faculte;
SELECT * FROM etudiant;
SELECT * FROM enseignant;
SELECT * FROM affectation;
SELECT * FROM emploi_temps;

SELECT nom_fac, localite, recteur FROM faculte;
SELECT nom_etud, age_etud, ville FROM etudiant;
SELECT nom_ens, grade, salaire FROM enseignant;
SELECT nom_et, groupe FROM affectation;
SELECT nom_ens, matiere, salle FROM emploi_temps;

ALTER TABLE faculte ADD COLUMN nb_etudiant INT;
DESCRIBE faculte;
ALTER TABLE etudiant MODIFY age_etud SMALLINT UNSIGNED NOT NULL;
DESCRIBE etudiant;
ALTER TABLE enseignant ADD COLUMN email_ens VARCHAR(100);
DESCRIBE enseignant;
ALTER TABLE affectation ADD COLUMN annee_scolaire VARCHAR(10);
DESCRIBE affectation;
ALTER TABLE emploi_temps MODIFY heure TIME NOT NULL;
DESCRIBE emploi_temps;

SELECT * FROM faculte;
SELECT * FROM etudiant;
SELECT * FROM enseignant;
SELECT * FROM affectation;
SELECT * FROM emploi_temps;