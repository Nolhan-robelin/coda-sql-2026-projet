-- =====================================================================
-- Cinémas de Dijon - requêtes
-- Une seule requête SELECT après chaque marqueur « -- Qn ». Ne changez
-- ni les marqueurs ni les noms de colonnes demandés.
-- Semaine de référence : du lundi 11 au dimanche 17 janvier 2027.
-- =====================================================================

-- Q1 Séances de la semaine et prix moyen, pour chaque cinéma (cinema, nb_seances, prix_moyen)
SELECT c.nom AS cinema, COUNT(s.id_seance) AS nb_seances, AVG(s.prix) AS prix_moyen
FROM cinemas c
JOIN seances s ON c.id_cinema = s.id_cinema
WHERE s.date_seance BETWEEN '2027-01-11' AND '2027-01-17'
GROUP BY c.id_cinema, c.nom;

-- Q2 Séance la moins remplie, ex æquo compris (cinema, salle, film, debut, taux_remplissage)
SELECT c.nom AS cinema, sa.nom AS salle, f.nom AS film, s.date AS debut, (s.place_vendu / sa.capacite) * 100 AS taux_remplissage
FROM cinemas c
JOIN seances s ON c.id_cinema = s.id_cinema
JOIN salles sa ON s.id_salle = sa.id_salle
JOIN films f ON s.id_film = f.id_film
WHERE s.date_seance BETWEEN '2027-01-11' AND '2027-01-17'
GROUP BY c.id_cinema, c.nom, sa.id_salle, sa.nom, f.id_film, f.nom, s.date, s.place_vendu, sa.capacite;

-- Q3 Films projetés dans au moins 3 cinémas (film, nb_cinemas)
SELECT f.nom AS film, COUNT(DISTINCT c.id_cinema) AS nb_cinemas
FROM films f
JOIN seances s ON f.id_film = s.id_film
JOIN cinemas c ON s.id_cinema = c.id_cinema
WHERE s.date_seance BETWEEN '2027-01-11' AND '2027-01-17'
GROUP BY f.id_film, f.nom
HAVING COUNT(DISTINCT c.id_cinema) >= 3;

-- Q4 Films sans aucune séance de la semaine à moins de 7 € (film)
SELECT f.nom AS film
FROM films f
LEFT JOIN seances s ON f.id_film = s.id_film AND s.date_seance BETWEEN '2027-01-11' AND '2027-01-17'
WHERE s.id_film IS NULL OR s.prix >= 7.0;

-- Q5 Top 3 des films par places vendues, ex æquo compris (film, places_vendues)
SELECT f.nom AS film, SUM(s.place_vendu) AS places_vendues
FROM films f
JOIN seances s ON f.id_film = s.id_film
WHERE s.date_seance BETWEEN '2027-01-11' AND '2027-01-17'
GROUP BY f.id_film, f.nom
ORDER BY places_vendues DESC
LIMIT 3;
