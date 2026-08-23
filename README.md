# Database Gestion Hôpital

Projet de base de données relationnelle (MySQL) pour la gestion d'un
hôpital : malades, chambres/bâtiments, unités fonctionnelles, personnel
médical, visites, analyses, interventions, ordonnances et médicaments.

## Contenu

- [`Script-Gestion-Hopital.sql`](Script-Gestion-Hopital.sql) — script SQL
  complet : création de la base `GestionHopital`, des 17 tables, des
  clés primaires et étrangères, quelques modifications de schéma
  (ajout/suppression de colonnes et de contraintes), les données de
  test (INSERT) et 5 vues.
- [`Gestion Hopital.odt`](Gestion%20Hopital.odt) — document de
  restitution (modèle conceptuel/relationnel, description du schéma).

## Modèle de données

Principales entités et leurs relations :

- **Malade** — hospitalisé dans une `Chambre` (elle-même rattachée à un
  `Batiment` et une `UniteFonctionnelle`), reçoit des `Repas` (avec
  restrictions via `NePasServir`/`Composition`).
- **Medecin** / **Infirmiere** — rattachés à une `UniteFonctionnelle`.
- **Visite** — un médecin visite un malade à une date donnée ; peut
  déclencher une `Analyse`, une `InterventionPrescrite` ou une
  `Ordonnance` (détaillée par `LigneOrdonnance`).
- **ActeIntervention** — actes réalisés par une infirmière sur un
  malade.
- **Medicament** — référencé par les ordonnances, avec ses
  `ContreIndication` et `Incompatibilite`.

## Vues créées

- `meme_specialite_med` — paires de médecins partageant la même
  spécialité.
- `meme_age_malade` — paires de malades du même âge.
- `meme_unite_inf` — paires d'infirmières de la même unité
  fonctionnelle.
- `chambre_deux_lits` — malades hébergés dans une chambre à 2 lits.
- `meme_unite_inf_med` — infirmières de la même unité qu'un médecin
  donné (Charles Patrick).

## Utilisation

Exécuter le script dans un client MySQL (ex. MySQL Workbench, phpMyAdmin
ou en ligne de commande) :

```bash
mysql -u <utilisateur> -p < Script-Gestion-Hopital.sql
```

Le script crée la base `GestionHopital`, toutes les tables avec leurs
contraintes, insère des données de démonstration et crée les vues
listées ci-dessus.
