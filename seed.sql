-- =====================================================================
-- SEED - Cinémas de Dijon (6 cinémas, répartition variée des salles)
-- =====================================================================

-- 1. CINEMA (6 cinémas ; le n°6 n'a aucune salle ni séance)
INSERT INTO cinema (nom, adresse) VALUES
('Cinéma Darcy', '18 Place Darcy, 21000 Dijon'),
('Cinéma Devosge', '5 Rue Devosge, 21000 Dijon'),
('Cinéma Olympia', '2 Rue du Temple, 21000 Dijon'),
('Cinéma Cap Vert', '45 Avenue du Drapeau, 21000 Dijon'),
('Cinéma Toison d''Or', '15 Rue du Parc, 21000 Dijon'),
('Cinéma République', '8 Place de la République, 21000 Dijon');

-- 2. SALLE (12 salles réparties : 4, 3, 2, 2, 1, 0 ; seule la salle n°12 n'a pas de séance)
INSERT INTO salle (id_cinema, nom, capacite) VALUES
(1, 'Salle 1', 160),
(1, 'Salle 2', 120),
(1, 'Salle 3', 90),
(1, 'Salle 4', 75),
(2, 'Salle 1', 110),
(2, 'Salle 2', 85),
(2, 'Salle 3', 65),
(3, 'Salle 1', 130),
(3, 'Salle 2', 95),
(4, 'Salle A', 180),
(4, 'Salle B', 115),
(5, 'Grande Salle', 240);
-- Note : le cinéma n°6 n'a aucune salle ; la salle n°12 n'est reliée à aucune séance.

-- 3. FILM (12 films ; seul le film n°12 n'a aucune séance)
INSERT INTO film (nom, genre, duree, date_de_sortie) VALUES
('Les Lumières de Dijon', 'Drame', 112, '2026-03-15 00:00:00'),
('Nuit sur la Côte-d''Or', 'Thriller', 124, '2026-04-02 00:00:00'),
('Le Secret des Ducs', 'Aventure', 135, '2026-05-20 00:00:00'),
('Un Dimanche à la Halle', 'Comédie', 94, '2026-06-10 00:00:00'),
('Les Petits Renards', 'Animation', 88, '2026-07-01 00:00:00'),
('Éclats de Bourgogne', 'Documentaire', 101, '2026-08-14 00:00:00'),
('Dernier Train vers Lyon', 'Drame', 118, '2026-09-09 00:00:00'),
('Sous le Ciel de Novembre', 'Romance', 99, '2026-10-21 00:00:00'),
('Hiver au Canal', 'Drame', 107, '2026-11-11 00:00:00'),
('La Revanche du Chef', 'Comédie', 103, '2026-12-02 00:00:00'),
('Étoiles d''Or', 'Science-Fiction', 142, '2026-12-05 00:00:00'),
('Le Mystère de la Chouette', 'Animation', 91, '2027-02-10 00:00:00');
-- Note : le film n°12 n'a aucune séance associée.

-- 4. SEANCE (12 séances ; reliées aux salles 1..11 et aux films 1..11 ; prix NULL sur quelques-unes)
INSERT INTO seance (id_salle, id_film, prix, place_vendu, date) VALUES
(1, 1, 11.50, 95, '2026-12-14 18:00:00'),
(2, 2, 12.00, 80, '2026-12-14 20:30:00'),
(3, 3, 10.50, 60, '2026-12-15 17:30:00'),
(4, 4, NULL, 25, '2026-12-15 14:00:00'),
(5, 5, 8.50, 75, '2026-12-16 16:30:00'),
(6, 6, 9.50, 50, '2026-12-16 19:00:00'),
(7, 7, 11.00, 40, '2026-12-17 18:15:00'),
(8, 8, NULL, 0, '2026-12-17 21:00:00'),
(9, 9, 12.50, 70, '2026-12-18 15:00:00'),
(10, 10, 11.50, 110, '2026-12-18 18:30:00'),
(11, 11, NULL, 65, '2026-12-19 20:00:00'),
(1, 3, 10.00, 120, '2026-12-20 19:30:00');

-- 5. HISTORIQUE (12 entrées ; reliées aux cinémas 1..5 ; prix NULL sur 2 lignes)
INSERT INTO historique (id_cinema, date_seance, prix, place_vendu) VALUES
(1, '2026-10-01 20:00:00', 11.00, 120),
(1, '2026-10-05 18:30:00', 11.00, 90),
(1, '2026-10-12 21:00:00', NULL, 65),
(2, '2026-10-10 16:00:00', 9.50, 55),
(2, '2026-10-18 19:45:00', 10.50, 70),
(3, '2026-10-22 20:15:00', 12.00, 105),
(3, '2026-11-01 14:30:00', 8.00, 45),
(4, '2026-11-04 18:00:00', NULL, 95),
(4, '2026-11-09 20:30:00', 9.50, 80),
(5, '2026-11-15 17:00:00', 10.00, 160),
(5, '2026-11-20 19:15:00', 9.00, 145),
(2, '2026-11-28 21:00:00', 11.50, 60);