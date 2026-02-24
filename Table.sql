DROP DATABASE IF EXISTS ecole_sys;
CREATE DATABASE ecole_sys;
USE ecole_sys;

CREATE TABLE enseignant (
  id_enseignant INT AUTO_INCREMENT PRIMARY KEY,
  prenom        VARCHAR(100) NOT NULL,
  nom           VARCHAR(100) NOT NULL,
  email         VARCHAR(255) NOT NULL UNIQUE,
  date_entree   DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE etudiant (
  id_etudiant INT AUTO_INCREMENT PRIMARY KEY,
  prenom      VARCHAR(100) NOT NULL,
  nom         VARCHAR(100) NOT NULL,
  email       VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE promotion (
  id_promotion INT AUTO_INCREMENT PRIMARY KEY,
  nom_promo    VARCHAR(100) NOT NULL,
  niveau       VARCHAR(20)  NOT NULL,        
  annee        VARCHAR(9)   NULL             
) ENGINE=InnoDB;

CREATE TABLE matiere (
  id_matiere INT AUTO_INCREMENT PRIMARY KEY,
  code       VARCHAR(50)  NOT NULL UNIQUE,
  intitule   VARCHAR(150) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE enseignant_matiere (
  id_enseignant INT NOT NULL,
  id_matiere    INT NOT NULL,
  PRIMARY KEY (id_enseignant, id_matiere),
  CONSTRAINT fk_em_ens FOREIGN KEY (id_enseignant)
    REFERENCES enseignant(id_enseignant)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_em_mat FOREIGN KEY (id_matiere)
    REFERENCES matiere(id_matiere)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE inscription (
  id_inscription INT AUTO_INCREMENT PRIMARY KEY,
  id_etudiant    INT NOT NULL,
  id_promotion   INT NOT NULL,
  annee_scolaire VARCHAR(9) NOT NULL,       
  date_debut     DATE NOT NULL,
  date_fin       DATE NULL,
  CONSTRAINT fk_ins_etu FOREIGN KEY (id_etudiant)
    REFERENCES etudiant(id_etudiant)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_ins_pro FOREIGN KEY (id_promotion)
    REFERENCES promotion(id_promotion)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT uq_inscription UNIQUE (id_etudiant, annee_scolaire)
) ENGINE=InnoDB;

CREATE TABLE note (
  id_note        INT AUTO_INCREMENT PRIMARY KEY,
  id_etudiant    INT NOT NULL,
  id_matiere     INT NOT NULL,
  id_enseignant  INT NOT NULL,
  valeur         DECIMAL(4,2) NOT NULL CHECK (valeur >= 0 AND valeur <= 20),     
  date_publication DATE NOT NULL,
  CONSTRAINT fk_note_etu FOREIGN KEY (id_etudiant)
    REFERENCES etudiant(id_etudiant)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_note_mat FOREIGN KEY (id_matiere)
    REFERENCES matiere(id_matiere)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_note_ens FOREIGN KEY (id_enseignant)
    REFERENCES enseignant(id_enseignant)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT uq_note UNIQUE (id_etudiant, id_matiere)
) ENGINE=InnoDB;

CREATE TABLE absence (
  id_absence     INT AUTO_INCREMENT PRIMARY KEY,
  id_etudiant    INT NOT NULL,
  date_absence   DATE NOT NULL,
  minutes_retard INT  NOT NULL CHECK (minutes_retard >= 0),              
  justifie       BOOLEAN DEFAULT FALSE,  
  CONSTRAINT fk_abs_etu FOREIGN KEY (id_etudiant)
    REFERENCES etudiant(id_etudiant)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;