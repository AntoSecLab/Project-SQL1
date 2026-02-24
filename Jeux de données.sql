INSERT INTO enseignant (id_enseignant, prenom, nom, email, date_entree) VALUES
(1, 'Iruka',   'Umino',    'iruka.umino@konoha.edu',   '1995-04-01'),
(2, 'Kakashi', 'Hatake',   'kakashi.hatake@konoha.edu','1992-09-01'),
(3, 'Kurenai', 'Yuhi',     'kurenai.yuhi@konoha.edu',  '1994-09-01'),
(4, 'Asuma',   'Sarutobi', 'asuma.sarutobi@konoha.edu','1993-09-01');

INSERT INTO matiere (id_matiere, code,  intitule) VALUES
(1, 'NINJ',  'Ninjutsu'),
(2, 'GENJ',  'Genjutsu'),
(3, 'TAIJ',  'Taijutsu'),
(4, 'TACT',  'Tactiques & Stratégie');

INSERT INTO enseignant_matiere (id_enseignant, id_matiere) VALUES
(1, 4),
(2, 1),
(3, 2),
(4, 3);

INSERT INTO etudiant (id_etudiant, prenom, nom, email) VALUES
(1, 'Naruto',   'Uzumaki',  'naruto.uzumaki@konoha-etu.jp'),
(2, 'Sasuke',   'Uchiha',   'sasuke.uchiha@konoha-etu.jp'),
(3, 'Sakura',   'Haruno',   'sakura.haruno@konoha-etu.jp'),
(4, 'Shikamaru','Nara',     'shikamaru.nara@konoha-etu.jp'),
(5, 'Hinata',   'Hyuga',    'hinata.hyuga@konoha-etu.jp'),
(6, 'Kiba',     'Inuzuka',  'kiba.inuzuka@konoha-etu.jp');

INSERT INTO promotion (id_promotion, nom_promo, niveau, annee) VALUES
(1, 'Académie-Konoha', 'Genin', '1999-2000');

INSERT INTO inscription (id_inscription, id_etudiant, id_promotion, annee_scolaire, date_debut, date_fin) VALUES
(1, 1, 1, '1999-2000', '1999-09-01', NULL),
(2, 2, 1, '1999-2000', '1999-09-01', NULL),
(3, 3, 1, '1999-2000', '1999-09-01', NULL),
(4, 4, 1, '1999-2000', '1999-09-01', NULL),
(5, 5, 1, '1999-2000', '1999-09-01', NULL),
(6, 6, 1, '1999-2000', '1999-09-01', NULL);

INSERT INTO note (id_note, id_etudiant, id_matiere, id_enseignant, valeur, date_publication) VALUES
(1, 1, 1, 2, 12.50, '1999-12-15'), 
(2, 2, 1, 2, 18.00, '1999-12-15'), 
(3, 3, 1, 2, 14.00, '1999-12-15'), 
(4, 4, 1, 2, 13.50, '1999-12-15'), 
(5, 5, 1, 2, 15.50, '1999-12-15'), 
(6, 6, 1, 2, 11.00, '1999-12-15'); 

INSERT INTO note (id_note, id_etudiant, id_matiere, id_enseignant, valeur, date_publication) VALUES
(7, 1, 2, 3, 15.00, '2000-02-10'),
(8, 2, 2, 3, 13.00, '2000-02-10'),
(9, 3, 2, 3, 17.50, '2000-02-10'),
(10,4, 2, 3, 16.00, '2000-02-10'),
(11,5, 2, 3, 18.50, '2000-02-10'),
(12,6, 2, 3, 12.00, '2000-02-10');

INSERT INTO note (id_note, id_etudiant, id_matiere, id_enseignant, valeur, date_publication) VALUES
(13,1, 3, 4, 14.50, '2000-04-20'),
(14,2, 3, 4, 17.00, '2000-04-20'),
(15,3, 3, 4, 15.00, '2000-04-20'),
(16,4, 3, 4, 18.00, '2000-04-20'),
(17,5, 3, 4, 16.50, '2000-04-20'),
(18,6, 3, 4, 13.00, '2000-04-20');

INSERT INTO note (id_note, id_etudiant, id_matiere, id_enseignant, valeur, date_publication) VALUES
(19,1, 4, 1, 12.00, '2000-06-10'),
(20,2, 4, 1, 15.50, '2000-06-10'),
(21,3, 4, 1, 19.00, '2000-06-10'),
(22,4, 4, 1, 17.50, '2000-06-10'),
(23,5, 4, 1, 18.00, '2000-06-10'),
(24,6, 4, 1, 11.50, '2000-06-10');

INSERT INTO absence (id_absence, id_etudiant, date_absence, minutes_retard, justifie) VALUES
(1, 1, '1999-10-05', 15, 0), 
(2, 2, '1999-10-12',  5, 1),  
(3, 3, '1999-11-03', 12, 0),  
(4, 4, '1999-12-01',  0, 0),
(5, 5, '2000-01-20', 18, 0),  
(6, 6, '2000-02-14', 10, 1);  

