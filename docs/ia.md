# Une proposition d'IA, vérifiée

1. **Prompt utilisé** (copié tel quel) :
(Code SQL, nom recopié par faute de taille)

Fait moi une insertion de donnée de seed à partir de ce code SQL, il faut des valeur à NULL ou certaine n'ont pas de line direct avec d'autre, il faut qu'il y est entre 10 et 15 donné minimum par table

2. **Proposition reçue** (extrait utile) :
INSERT INTO salle (id_cinema, nom, capacite) VALUES
(1, 'Salle 1', 150),
(1, 'Salle 2', 110),
(1, 'Salle 3', 80),
(2, 'Salle 1', 95),
(2, 'Salle 2', 70),
(3, 'Salle 1', 130),
(4, 'Salle A', 180),
(4, 'Salle B', 120),
(5, 'Grande Salle', 240),
(6, 'Salle 1', 65),
(7, 'Salle 1', 85),
(8, 'Salle 1', 100);

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :
J'ai vérifié le nombre données qui n'avait aucun lien entre-elle pour voire si la place prise était nécessaire

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
J'ai donc gardé seulement 1-2 données  sans lien car le surplus pouvait rendre la lecture pénible et inutilement compliqué

5. **Ce que j'aurais dû préciser dans le prompt** :
Donnée un nombre maximum de valeur sans lien pour ne pas être débordé