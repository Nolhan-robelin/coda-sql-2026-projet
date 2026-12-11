# Description fonctionnelle

## Ce que la base doit permettre

## Entités et règles métier
<!-- Une règle par ligne, écrite comme un gérant de cinéma la dirait. -->
### Cinéma
* **Attributs :**
  * Nom (unique)
  * Adresse
* **Règles de gestion :**
  * Peut n'avoir aucune séance programmée.
  * Possède une ou plusieurs salles.

### Salle
* **Attributs :**
  * Nom (unique au sein d'un même cinéma, ex. « Salle 1 » peut exister dans deux cinémas différents)
  * Capacité (en nombre de places)

### Film
* **Attributs :**
  * Titre (identifiant unique)
  * Genre (ex. Comédie, Drame, Animation...) — *entité ou valeur distincte du film*
  * Durée (en minutes)
  * Année de sortie

### Séance
* **Composition :**
  * Un film projeté
  * Une salle
  * Une date et une heure de début
* **Attributs :**
  * Prix : connu ou à confirmer (inconnu)
  * Nombre de places vendues : compris entre `0` et la capacité maximale de la salle
* **Règles de gestion :**
  * Une salle ne peut pas démarrer deux séances au même moment.
  * Une séance dont le prix est inconnu reste tout de même programmée.
  * Historisation : les séances passées sont conservées et les séances futures sont enregistrées.

## Hypothèses
<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une
     phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les
     doubles programmes sont hors sujet. » -->
     
* **Non-chevauchement des séances :** Une séance ne peut pas démarrer dans une salle tant que la projection précédente (heure de début + durée du film) n'est pas terminée, car l'énoncé interdit seulement de commencer deux séances au même instant sans préciser la gestion de leur durée.
* **Cohérence chronologique :** La date d'une séance doit être postérieure ou égale à l'année de sortie du film, afin d'éviter la programmation incohérente d'un film avant sa sortie officielle.
* **Unicité du genre principal :** Un film est rattaché à un seul genre principal, car l'énoncé mentionne « un genre » au singulier sans préciser s'il peut être multiple.
* **Films et salles sans programmation :** Un film ou une salle peuvent exister dans la base sans être associés à une séance, ce qui permet d'enregistrer des films à venir ou des salles temporairement fermées.

## Limites connues
<!-- Ce que votre modèle ne gère pas (encore). -->
* **Absence de tarification différenciée :** Le modèle gère uniquement le « prix plein » et ne prend pas en charge les tarifs réduits (étudiant, enfant, senior, etc.).

* **Surplus de réservation** : Le modèle peut supporter d'avoir plus de place vendu que possible dans la salle
