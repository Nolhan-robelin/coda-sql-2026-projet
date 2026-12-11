# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    CINEMA ||--|{ SALLE : "possede"
    SALLE ||--o{ SALLE_SEANCE : "concerne"
    SEANCE ||--o{ SALLE_SEANCE : "occupe"
    FILM ||--o{ FILM_SEANCE : "est_programme_dans"
    SEANCE ||--o{ FILM_SEANCE : "projette"

    CINEMA {
        int id_cinema PK
        string nom UK
        string adresse
    }

    SALLE {
        int id_salle PK
        int id_cinema FK
        string nom
        int capacite
    }

    FILM {
        int id_film PK
        string nom
        string genre
        int duree
        timestamp date_de_sortie
    }

    SEANCE {
        int id_seance PK
        decimal prix
        int place_vendu
        timestamp date
    }

    SALLE_SEANCE {
        int id_salle PK,FK
        int id_seance PK,FK
    }

    FILM_SEANCE {
        int id_film PK,FK
        int id_seance PK,FK
    }

    HISTORIQUE {
        int id_historique PK
        int id_seance
        timestamp date_seance
        decimal prix
        int place_vendu
    }
```

## Cardinalités
<!-- Lisez chaque relation dans les deux sens, en français. -->
Un cinema possède une ou plusieurs salles \
Une salle se trouve dans un et un seul cinema \
Une salle peut accueillir aucune ou plusieurs séances \
Une séance peut être accueilie dans une ou plusieurs salles \
Une séance projettent un ou plusieurs films \
Un film peut être projeté dans une ou plusieurs séances