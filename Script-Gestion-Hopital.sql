CREATE DATABASE GestionHopital;
USE GestionHopital;
CREATE TABLE Malade(no_malade INT ,nom VARCHAR(15),prenom VARCHAR(15),adresse VARCHAR(15),sexe CHAR(1),age INT,contre_indication VARCHAR(15),date_entree DATE,no_chambre INT,no_batiment INT);
CREATE TABLE Plats(nomPlats VARCHAR(15));
CREATE TABLE Repas(dateR DATE,type VARCHAR(15),no_malade INT);
CREATE TABLE Batiment(no_batiment INT);
CREATE TABLE UniteFonctionnelle(no_unite INT,nom_unite VARCHAR(15));
CREATE TABLE Chambre(no_chambre INT,nb_lits INT,no_batiment INT,no_unite INT);
CREATE TABLE Medecin(no_medecin INT,nom_medecin VARCHAR(15),prenom_medecin VARCHAR(15),specialite VARCHAR(15),no_unite INT);
CREATE TABLE  Infirmiere(no_infirmiere INT,nom_infirmiere VARCHAR(15),no_unite INT);
CREATE TABLE Visite(dateVisite DATE,commentaire VARCHAR(15),no_malade INT,no_medecin INT);
CREATE TABLE Analyse(nom VARCHAR(15),date_heure_prelevement DATETIME,date_heure_expedition DATETIME, date_heure_resultat DATETIME,resultat VARCHAR(15),dateVisite DATE,no_malade INT,no_infirmiere INT,no_unite INT);
CREATE TABLE ActeIntervention(heure_date DATETIME,commentaire VARCHAR(15),no_malade INT,no_infirmiere INT);
CREATE TABLE Ordonnance(no_ordonnance INT,date_heure_transmission DATETIME, date_heure_reception DATETIME,dateVisite DATE,no_malade INT);
CREATE TABLE Medicament(reference_medicament VARCHAR(15),inventaire_medicament INT);
CREATE TABLE ContreIndication(nom VARCHAR(15),commentaire VARCHAR(15),referenceMedicament VARCHAR(15));
CREATE TABLE NePasServir(no_malade INT,nomPlats VARCHAR(15));
CREATE TABLE Composition(nom VARCHAR(15),dateR DATE,type VARCHAR(15),no_maladie INT);
CREATE TABLE InterventionPrescrite(dateVisite DATE,no_malade INT,no_medecin INT,no_unite INT,commentaire VARCHAR(15), date_heure_prevue DATETIME, date_heure_effective DATETIME,resultat VARCHAR(15));
CREATE TABLE LigneOrdonnance(no_ordonnance INT,reference_medicament VARCHAR(15),posologie VARCHAR(15),refusProbleme ENUM('accepter', 'refuser '));
CREATE TABLE Incompatibilite (reference_medicament VARCHAR(15),raisonCirconstance VARCHAR(15));


/*cles primaires*/

ALTER TABLE Malade ADD CONSTRAINT pk_no_malade PRIMARY KEY(no_malade);
ALTER TABLE Plats ADD CONSTRAINT pk_nomPlats PRIMARY KEY(nomPlats);
ALTER TABLE Repas ADD CONSTRAINT pk_date_no_malade PRIMARY KEY(dateR,type,no_malade);
ALTER TABLE Batiment ADD CONSTRAINT pk_no_batiment PRIMARY KEY(no_batiment);
ALTER TABLE UniteFonctionnelle ADD CONSTRAINT pk_no_unite PRIMARY KEY(no_unite);
ALTER TABLE Chambre ADD CONSTRAINT pk_no_chambre PRIMARY KEY(no_chambre);
ALTER TABLE Medecin ADD CONSTRAINT pk_no_med PRIMARY KEY(no_medecin);
ALTER TABLE Infirmiere ADD CONSTRAINT pk_no_inf PRIMARY KEY(no_infirmiere);
ALTER TABLE Visite ADD CONSTRAINT pk_dateV_no_malade_nommedecin PRIMARY KEY(dateVisite,no_malade,no_medecin);
ALTER TABLE Analyse ADD CONSTRAINT pk_no_dateV_no_mal  PRIMARY KEY(dateVisite,no_malade);
ALTER TABLE ActeIntervention ADD CONSTRAINT pk_heur_no_mal PRIMARY KEY(heure_date,no_malade);
ALTER TABLE Ordonnance ADD CONSTRAINT pk_no_ord PRIMARY KEY(no_ordonnance);
ALTER TABLE Medicament ADD CONSTRAINT pk_no_ref_med PRIMARY KEY(reference_medicament);
ALTER TABLE ContreIndication ADD CONSTRAINT pk_nom_refmed PRIMARY KEY(nom,referencemedicament);
ALTER TABLE NePasServir ADD CONSTRAINT pk_no_malade PRIMARY KEY(no_malade,nomPlats);
ALTER TABLE Composition ADD CONSTRAINT pk_nom_dat_typ_nomal PRIMARY KEY(nom,dateR,type,no_maladie);
ALTER TABLE InterventionPrescrite ADD CONSTRAINT pk_datV_nomal_noun PRIMARY KEY(dateVisite,no_malade, no_medecin,no_unite);
ALTER TABLE LigneOrdonnance ADD CONSTRAINT pk_no_ord_ref_med PRIMARY KEY(no_ordonnance,reference_medicament);
ALTER TABLE Incompatibilite ADD CONSTRAINT pk_ref_med PRIMARY KEY(reference_medicament);

/*cle etrangere */
ALTER TABLE Malade ADD CONSTRAINT fk_malade_chamb FOREIGN KEY (no_chambre) REFERENCES Chambre(no_chambre);
ALTER TABLE Malade ADD CONSTRAINT fk_malade_no_bat FOREIGN KEY (no_batiment) REFERENCES Batiment(no_batiment);
ALTER TABLE Repas ADD CONSTRAINT fk_repas FOREIGN KEY (no_malade) REFERENCES Malade(no_malade);
ALTER TABLE Chambre ADD CONSTRAINT fk_batiment_chambre_chambre FOREIGN KEY (no_batiment) REFERENCES Batiment(no_batiment),ADD CONSTRAINT fk_bat_chamb FOREIGN KEY (no_unite) REFERENCES UniteFonctionnelle(no_unite) ;
ALTER TABLE Medecin ADD CONSTRAINT fk_untFonc_med FOREIGN KEY (no_unite) REFERENCES UniteFonctionnelle (no_unite);
ALTER TABLE Infirmiere ADD CONSTRAINT fk_untFonc_infirm FOREIGN KEY (no_unite) REFERENCES UniteFonctionnelle (no_unite);
ALTER TABLE Visite ADD CONSTRAINT fk_malade_mal_visite FOREIGN KEY (no_malade) REFERENCES Malade (no_malade), ADD CONSTRAINT fk_medecin_med_visite FOREIGN KEY (no_medecin) REFERENCES Medecin (no_medecin);
ALTER TABLE Analyse ADD CONSTRAINT fk_visite_date_analyse FOREIGN KEY (dateVisite) REFERENCES Visite(dateVisite), ADD CONSTRAINT fk_malade_mal_analyse FOREIGN KEY (no_malade) REFERENCES Malade(no_malade), ADD CONSTRAINT fk_infirmiere_noinf_analyse FOREIGN KEY (no_infirmiere) REFERENCES Infirmiere(no_infirmiere), ADD CONSTRAINT fk_untfonct_nount_analyse FOREIGN KEY (no_unite) REFERENCES UniteFonctionnelle(no_unite);
ALTER TABLE ActeIntervention  ADD CONSTRAINT fk_malade_mal_acteInt FOREIGN KEY (no_malade) REFERENCES Malade(no_malade), ADD CONSTRAINT fk_infirmiere_noinf_acteInt FOREIGN KEY (no_infirmiere) REFERENCES Infirmiere(no_infirmiere);
ALTER TABLE Ordonnance  ADD CONSTRAINT fk_visite_date_ordonnance FOREIGN KEY (dateVisite) REFERENCES Visite(dateVisite), ADD CONSTRAINT fk_malade_mal_ordonnance FOREIGN KEY (no_malade) REFERENCES Malade(no_malade);
ALTER TABLE ContreIndication ADD CONSTRAINT fk_medi_ref_contrInd FOREIGN KEY(referenceMedicament) REFERENCES Medicament(reference_medicament);
ALTER TABLE NePasServir ADD CONSTRAINT fk_malade_mal_nepasservir FOREIGN KEY (no_malade) REFERENCES Malade(no_malade), ADD CONSTRAINT fk_plats_nomplats_nepasservir FOREIGN KEY (nomPlats) REFERENCES Plats(nomPlats);
ALTER TABLE Composition ADD CONSTRAINT fk_contrInd_nom_comp FOREIGN KEY(nom) REFERENCES ContreIndication(nom), ADD CONSTRAINT fk_repas_date_comp FOREIGN KEY(dateR,type,no_maladie) REFERENCES Repas(dateR,type,no_malade);
ALTER TABLE InterventionPrescrite ADD CONSTRAINT fk_visite_date_intpresc FOREIGN KEY (dateVisite,no_malade,no_medecin) REFERENCES Visite(dateVisite,no_malade,no_medecin),ADD CONSTRAINT fk_untfonct_nount_intpresc FOREIGN KEY (no_unite) REFERENCES UniteFonctionnelle(no_unite);
ALTER TABLE LigneOrdonnance ADD CONSTRAINT fk_ord_ordonnance_ligneord FOREIGN KEY (no_ordonnance) REFERENCES Ordonnance(no_ordonnance),ADD CONSTRAINT fk_medicament_refmed_ligneord FOREIGN KEY (reference_medicament) REFERENCES Medicament(reference_medicament);
ALTER TABLE Incompatibilite ADD CONSTRAINT fk_medicament_refmed_incomp FOREIGN KEY (reference_medicament) REFERENCES Medicament(reference_medicament);

/* add colonnes */
ALTER TABLE Medecin ADD Adresse VARCHAR(100) NOT NULL;
ALTER TABLE Medecin ADD Telephone VARCHAR(30) UNIQUE;
ALTER TABLE Medecin ADD Sexe ENUM('M', 'F');
ALTER TABLE Medecin ADD Courriel VARCHAR(50) UNIQUE;
ALTER TABLE Medecin ADD Salaire DOUBLE;
ALTER TABLE Medecin DROP Courriel;
/*suppression cles etrangeres*/
ALTER TABLE Malade DROP FOREIGN KEY fk_malade_chamb;
ALTER TABLE Malade DROP FOREIGN KEY fk_malade_no_bat;
ALTER TABLE Chambre DROP FOREIGN KEY fk_batiment_chambre_chambre;
ALTER TABLE Visite DROP FOREIGN KEY fk_medecin_med_visite;

/*suppression cles primaires*/
ALTER TABLE Batiment DROP PRIMARY KEY;
ALTER TABLE Chambre DROP PRIMARY KEY;
ALTER TABLE Medecin DROP PRIMARY KEY;

/* remettre cles primaire*/
ALTER TABLE Batiment ADD CONSTRAINT pk_no_batiment PRIMARY KEY(no_batiment);
ALTER TABLE Chambre ADD CONSTRAINT pk_no_chambre PRIMARY KEY(no_chambre);
ALTER TABLE Medecin ADD CONSTRAINT pk_no_med PRIMARY KEY(no_medecin);
/*remettre cles etrangeres*/
ALTER TABLE Malade ADD CONSTRAINT fk_malade_chamb FOREIGN KEY (no_chambre) REFERENCES Chambre(no_chambre);
ALTER TABLE Malade ADD CONSTRAINT fk_malade_no_bat FOREIGN KEY (no_batiment) REFERENCES Batiment(no_batiment);
ALTER TABLE Visite ADD CONSTRAINT fk_medecin_med_visite FOREIGN KEY (no_medecin) REFERENCES Medecin (no_medecin);
/*Insertions*/
INSERT INTO Plats VALUES ('Mais Collé'),('Riz Complet'),('Blé'),('Petit-mil Collé'),('Macaroni'),('Spaguetti'),('Pain'),('Bonbon'),('La Bouillie'),('Purée De Pois');
INSERT INTO Batiment VALUES (10),(11),(12),(13),(14),(15),(16),(17),(18),(19);
INSERT INTO UniteFonctionnelle VALUES (5,'Urgence'),(6,'Cardiologie'),(7,'Dermatologie'),(8,'Churigie-Ostl.'),(9,'Pneumologie'),(10,'Neurologie'),(11,'Pédiatrie'),(12,'Hémodialyse'),(13,'Bloc Opératoire'),(14,'Laboratoire') ;

INSERT INTO Medicament VALUES ('Ref-15',100),('Xanax',101),('Propofan',102),('Amoxicilline',103),('Amoxapine',104),('Paracetamol',105),('Alpalide',106),('Chloramex',107),('Acetaminophène',108),('Morphine',109);
INSERT INTO Chambre VALUES (1,2,10,5),(2,3,11,8),(3,2,11,7),(4,2,13,7),(5,2,10,6),(6,5,15,8),(7,2,16,9),(8,2,17,13),(9,2,18,11),(10,6,19,14);
INSERT INTO Medecin VALUES (100,'PIERRE LOUIS','Guy','Churigien',8,'Turgeau 22','33265422','M',40000),(200,'Edmond','Lerodson','Cardiologue',6,'Marin #23','33565423','M',40000),(300,'Fefié','Davilarson','Neurologue',10,'Tabarre 43','33267422','F',60000),(400,'Gustinvil','Norry Gusty','Pédiatre',11,'Clercine 18','33265412','F',60000),(500,'Charles','Patrick','Churigien',8,'Petion-ville','33265452','M',60000),(600,'Jean Baptiste','Jacques','Cardiologue',6,'Turgeau 22','37265482','M',40000),(700,'Antiochus','Jn Woobens','Churigien',14,'Delmas 33','36265492','M',40000),(800,'Barella','Marc-Arthur','Osteologue',8, 'Delmas 65','35265562','M',40000),(900,'Lagredel','Kervens','Pneumologue',5, 'Turgeau 22', '34265422', 'M', 40000),(1000,'Jean Paul','Junior','Pédiatre',5, 'Bon Repos','33265410','M',40000);
INSERT INTO Infirmiere VALUES (110,'Maritzar',5),(111,'Delpèche',5),(112,'Lisa',8),(113,'Josianne',5),(114,'Manman Lavi',8),(115,'Stephania',6), (116,'Samantha',6),(117,'Cassandra',8),(118,'Bethina',10),(119,'Rebecca',11);
INSERT INTO Malade VALUES (61,'Paul','Magalie','Bute Boyer','F',80,'Courage', '2022-07-18',1,10), (62,'Joseph','Eric','Clercine','M',25,'Espoir', '2022-08-21',1,10), (63,'Anne','Florna','Leogane','F',86,'Courage', '2022-05-18',3,11), (64,'Joseph','Marthin','Bute Boyer','M',90,'Courage', '2022-07-11',4,13), (65,'Joseph','Mamoune','Centre Ville','F',10,'Courage', '2022-08-20',8,13), (66,'Sadrac','Donald','Marin 44','M',80,'Espoir', '2022-07-18',2,11), (67,'Paul','Sebastien','Clercine','M',15,'Espoir', '2022-05-21',3,11), (68,'Dorsainvil','Baby','Mais Gate','F',16,'Courage', '2022-08-18',4,13), (69,'Pablo','Celois','Bute Boyer','M',55,'Courage', '2022-06-11',5,10), (70,'Hello','Baby','Centre Ville','F',10,'Espoir', '2022-08-20',6,15);
INSERT INTO Repas VALUES ('2022-07-21','sale',61),( '2022-08-22','sale',62), ('2022-08-22','sale',61), ('2022-07-21','sucre',63), ('2022-08-21','sucre',64), ('2022-08-25','sucre',65), ('2022-08-21','sale',66), ('2022-08-22','sale',66), ('2022-08-25','sucre',69), ('2022-08-21','sale',70);
INSERT INTO Visite VALUES('2022-08-09','no comments',61,100), ('2022-08-22','no comments',65,200), ('2022-08-10','no comments',69,700), ('2022-08-30','no comments',70,800), ('2022-08-19','no comments',61,200), ('2022-08-25','no comments',70,100), ('2022-08-09','no comments',64,100), ('2022-08-09','no comments',66,900), ('2022-06-21','no comments',63,800), ('2022-07-22','no comments',67,800);
INSERT INTO Analyse VALUES ('Echographie', '2022-08-10 07:30:59', '2022-08-10 09:30:25', '2022-08-11 08:30:25','Anomalie type 3','2022-08-09',61,110,5), ('Sonographie', '2022-08-11 07:30:59', '2022-08-11 09:30:25', '2022-08-12 08:30:25','Fracture','2022-08-22',65,111,5), ('Radiographie', '2022-08-05 07:30:59', '2022-08-05 09:30:25', '2022-08-09 08:30:25','Fellure','2022-08-30',70,112,8), ('Echographie', '2022-08-10 07:30:59', '2022-08-10 09:30:25', '2022-08-11 08:30:25','Anomalie type 3','2022-08-10',69,113,5), ('Cardiographie', '2022-08-11 07:30:59', '2022-08-11 09:30:25', '2022-08-12 08:30:25','Cardio-vascul.','2022-08-19',61,115,6), ('Radiographie', '2022-08-05 07:30:59', '2022-08-05 09:30:25', '2022-08-09 08:30:25','Fellure','2022-06-21',63,114,8), ('Echographie', '2022-08-10 07:30:59', '2022-08-10 09:30:25', '2022-08-11 08:30:25','Anomalie type 3','2022-07-22',67,110,5), ('Sonographie', '2022-08-11 07:30:59', '2022-08-11 09:30:25', '2022-08-12 08:30:25','Fracture','2022-08-19',63,111,5), ('Radiographie', '2022-08-05 07:30:59', '2022-08-05 09:30:25', '2022-08-09 08:30:25','Fellure','2022-07-22',70,112,8),('Radiographie', '2022-08-05 07:30:59', '2022-08-05 09:30:25', '2022-08-09 08:30:25','Fellure','2022-06-21',64,112,8);

INSERT INTO ActeIntervention VALUES ('2022-07-19 08:30:59','no comments',61,110), ('2022-07-20 08:30:59','no comments',61,110), ('2022-07-21 08:30:59','no comments',61,110), ('2022-07-22 08:30:59','no comments',61,110), ('2022-07-23 08:30:59','no comments',61,110), ('2022-08-21 08:30:59','no comments',70, 114), ('2022-08-21 09:30:59','no comments',70,114), ('2022--08-21 10:30:59','no comments',70, 114), ('2022--08-21 11:30:59','no comments',70, 114), ('2022--08-21 12:30:59','no comments',70, 114);
INSERT INTO Ordonnance VALUES(30,'2022-08-09 09:30:25','2022-08-09 12:30:25', '2022-08-09',61), (31,'2022-08-22 09:30:25','2022-08-22 12:30:25', '2022-08-22',65), (32,'2022-08-10 09:30:25','2022-08-10 12:30:25', '2022-08-10',69),(33,'2022-08-30 09:30:25','2022-08-30 12:30:25', '2022-08-30',70),(34,'2022-08-19 09:30:25','2022-08-19 12:30:25', '2022-08-19',61),(35,'2022-08-25 09:30:25','2022-08-25 12:30:25', '2022-08-25',70),(36,'2022-08-09 09:30:25','2022-08-09 12:30:25', '2022-08-09',64),(37,'2022-08-09 09:30:25','2022-08-09 12:30:25', '2022-08-09',66),(38,'2022-06-21 09:30:25','2022-06-21 12:30:25', '2022-06-21',63),(39,'2022-07-22 09:30:25','2022-07-22 12:30:25', '2022-07-22',67);

INSERT INTO ContreIndication VALUES('Allergie','no comments', 'Paracetamol'),('Vertige','no comments', 'Morphine'),('Allergie','no comments','Ref-15'),('Allergie','no comments','Xanax'), ('Allergie','no comments','Propofan'),('Allergie','no comments','Amoxicilline'),('Allergie','no comments','Amoxapine'),('Allergie','no comments','Alpalide'),('Allergie','no comments','Chloramex'), ('Allergie','no comments', 'Acetaminophène');

INSERT INTO NePasServir VALUES (61,'Mais Collé'),(62,'Mais Collé'),(63,'Petit-mil Collé'),(64,'Spaguetti'),(65,'Bonbon'),(66,'Mais Collé'),(67,'Mais Collé'),(68,'Petit-mil Collé'),(69, 'Spaguetti'),(70,'Bonbon');
INSERT INTO Composition VALUES ('Allergie', '2022-07-21','sale',61),('Vertige', '2022-08-22','sale',62), ('Allergie', '2022-08-22','sale',61),('Allergie', '2022-07-21','sucre',63),('Allergie', '2022-08-21','sucre',64), ('Allergie', '2022-08-25','sucre',65),('Allergie', '2022-08-21','sale',66),('Allergie', '2022-08-22','sale',66), ('Allergie', '2022-08-25','sucre',69),('Allergie', '2022-08-21','sale',70);

INSERT INTO InterventionPrescrite VALUES ('2022-08-09',61,100,5, 'no comments', '2022-08-10 09:30:30', '2022-08-11 09:30:30','Bien'), ('2022-08-22',65,200,6, 'no comments', '2022-08-22 09:30:30', '2022-08-22 09:30:30','Tres Bien'), ('2022-08-10',69,700,5, 'no comments', '2022-08-10 12:30:30', '2022-08-11 12:30:30','Tres Bien'), ('2022-08-30',70,800,8, 'no comments', '2022-08-30 01:30:30', '2022-08-30 09:30:30','Bien'), ('2022-08-19',61,200,6, 'no comments', '2022-08-22 09:30:30', '2022-08-22 09:30:30','Pas Bien'),('2022-08-25',70,100,5, 'no comments', '2022-08-27 09:30:30', '2022-08-27 09:30:30','Bien'), ('2022-08-09',64,100,8, 'no comments', '2022-08-12 09:30:30', '2022-08-13 09:30:30','Mal'), ('2022-08-09',66,900,9, 'no comments', '2022-08-10 09:30:30', '2022-08-11 09:30:30','Bien'), ('2022-06-21',63,800,10, 'no comments', '2022-06-22 09:30:30', '2022-06-22 09:30:30','Bien'), ('2022-07-22',67,800,8, 'no comments', '2022-08-10 09:30:30', '2022-08-11 09:30:30','Bien');
	
INSERT INTO ligneOrdonnance VALUES(30,'Ref-15','3','Accepter'),(31,'Propofan','3','Accepter'),(32,'Amoxicilline','3','Accepter'),(33,'Ref-15','3','Refuser'), (34,'Amoxapine','1','Accepter'),(35,'Paracetamol','2','Accepter'),(36,'Alpalide','2','Accepter'),(37,'Chloramex','2','Accepter'),(38,'Acetaminophène','3','Accepter'),(39,'Morphine','1','Refuser');

INSERT INTO Incompatibilite VALUES('Ref-15','Fatigue'), ('Propofan','Maux de tete'), ('Amoxicilline','Infection'), ('Amoxapine','Fatigue'), ('Paracetamol','Douleur'), ('Alpalide','Maux de tete'), ('Chloramex','Fatigue'), ('Acetaminophène','Fatigue'), ('Xanax','Virus'), ('Morphine','Douleur');

/*Creation Vues*/
CREATE VIEW meme_specialite_med AS SELECT CONCAT(m1.nom_medecin,'  ',m1.prenom_medecin) AS NomComplet1,CONCAT(m2.nom_medecin,'  ',m2.prenom_medecin) AS NomComplet2, m2.specialite FROM Medecin m1,Medecin m2 WHERE m1.specialite=m2.specialite AND (m1.nom_medecin,m1.nom_medecin)>(m2.nom_medecin,m2.nom_medecin) ORDER BY m2.specialite;

CREATE VIEW meme_age_malade AS SELECT CONCAT(m1.nom,'  ',m1.prenom) AS NomComplet1,CONCAT(m2.nom,'  ',m2.prenom) AS NomComplet2,m1.age FROM malade m1,malade m2 WHERE m1.age=m2.age AND (m1.nom,m1.prenom)>(m2.nom,m2.prenom) ORDER BY m1.age;
CREATE VIEW meme_unite_inf AS SELECT i1.nom_infirmiere AS nom_1,i2.nom_infirmiere AS nom_2, i1.no_unite FROM Infirmiere i1, Infirmiere i2 WHERE i1.no_unite=i2.no_unite  AND i1.nom_infirmiere>i2.nom_infirmiere ORDER BY no_unite;

CREATE VIEW chambre_deux_lits AS SELECT f1.* FROM Malade f1,Chambre WHERE f1.no_chambre=Chambre.no_chambre AND nb_lits=2;

CREATE VIEW meme_unite_inf_med AS SELECT f1.* FROM Infirmiere f1,Medecin WHERE f1.no_unite=Medecin.no_unite AND nom_medecin='Charles' AND prenom_medecin='Patrick';




