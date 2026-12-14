-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par une ligne :
--     -- @refuse <libellé>    l'instruction doit être refusée par une contrainte
--     -- @accepte <libellé>   l'instruction doit être acceptée
-- Le vérificateur exécute chaque bloc après seed.sql, puis l'annule.
-- Au moins 6 @refuse, et des @accepte pour les cas limites valides.
-- =====================================================================

-- @refuse cinema_nom_duplique
INSERT INTO cinema (nom, adresse)
VALUES ('Cinéma Darcy', '99 Rue des Forges, 21000 Dijon');

-- @refuse cinema_adresse_dupliquee
INSERT INTO cinema (nom, adresse)
VALUES ('Cinéma Dijon Nord', '18 Place Darcy, 21000 Dijon');

-- @refuse cinema_nom_null
INSERT INTO cinema (nom, adresse)
VALUES (NULL, '25 Rue de la Préfecture, 21000 Dijon');

-- @accepte cinema_ajout_septieme_cinema_valide
INSERT INTO cinema (nom, adresse)
VALUES ('Cinéma Dijon Nord', '25 Rue de la Préfecture, 21000 Dijon');

-- @refuse salle_nom_duplique_meme_cinema
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (1, 'Salle 1', 140);

-- @refuse salle_capacite_nulle
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (6, 'Salle 1', 0);

-- @refuse salle_capacite_negative
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (6, 'Salle 1', -50);

-- @refuse salle_cinema_inexistant
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (999, 'Salle 1', 100);

-- @accepte salle_meme_nom_autre_cinema
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (6, 'Salle 1', 95);

-- @accepte salle_capacite_minimale_un
INSERT INTO salle (id_cinema, nom, capacite)
VALUES (6, 'Petite Salle', 1);

-- @refuse film_nom_duplique
INSERT INTO film (nom, genre, duree, date_de_sortie)
VALUES ('Les Lumières de Dijon', 'Comédie', 90, '2026-06-01 00:00:00');

-- @refuse film_duree_nulle_ou_negative
INSERT INTO film (nom, genre, duree, date_de_sortie)
VALUES ('Court Essai Invalide', 'Drame', 0, '2026-07-01 00:00:00');

-- @accepte film_duree_minimale_une_minute
INSERT INTO film (nom, genre, duree, date_de_sortie)
VALUES ('Bande-Annonce Spéciale', 'Court-métrage', 1, '2026-12-01 00:00:00');

-- @refuse seance_prix_nul_ou_negatif
INSERT INTO seance (id_salle, id_film, prix, place_vendu, date)
VALUES (12, 12, -5.00, 10, '2026-12-21 18:00:00');

-- @refuse seance_salle_inexistante
INSERT INTO seance (id_salle, id_film, prix, place_vendu, date)
VALUES (999, 12, 10.50, 0, '2026-12-21 20:00:00');

-- @refuse seance_film_inexistant
INSERT INTO seance (id_salle, id_film, prix, place_vendu, date)
VALUES (12, 999, 10.50, 0, '2026-12-21 20:00:00');

-- @accepte seance_prix_null_et_places_par_defaut
INSERT INTO seance (id_salle, id_film, prix, date)
VALUES (12, 12, NULL, '2026-12-21 19:00:00');

-- @accepte seance_salle_et_film_sans_seance_prealable
INSERT INTO seance (id_salle, id_film, prix, place_vendu, date)
VALUES (12, 12, 9.50, 20, '2026-12-22 17:00:00');

-- @refuse historique_prix_negatif
INSERT INTO historique (id_cinema, date_seance, prix, place_vendu)
VALUES (1, '2026-09-15 20:00:00', -5.00, 40);

-- @refuse historique_cinema_inexistant
INSERT INTO historique (id_cinema, date_seance, prix, place_vendu)
VALUES (999, '2026-09-15 20:00:00', 10.00, 40);

-- @accepte historique_prix_null_sur_cinema_existant
INSERT INTO historique (id_cinema, date_seance, prix, place_vendu)
VALUES (6, '2026-09-15 20:00:00', NULL, 0);