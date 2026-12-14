# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    CINEMA ||--|{ SALLE : "possede"
    SALLE ||--o{ SEANCE : "accueille"
    FILM ||--o{ SEANCE : "est_projete_dans"
    HISTORIQUE ||--|{ CINEMA : "appartient"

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
        int id_salle FK
        int id_film FK
        decimal prix
        int place_vendu
        timestamp date
    }

    HISTORIQUE {
        int id_historique PK
        int id_cinema FK
        timestamp date_seance
        decimal prix
        int place_vendu
    }
```

## Cardinalités
<!-- Lisez chaque relation dans les deux sens, en français. -->
Un cinema possède une ou plusieurs salles (1,n)\
Une salle se trouve dans un et un seul cinema (1,1)\
Une salle peut accueillir aucune ou plusieurs séances (0,n)\
Une séance se déroule dans une et une seule salle. (1,1)\
Une séance projette un et un seul film (1,1)\
Un film peut être projeté dans aucune ou plusieurs séances (0,n)
Un historique appartient à un et un seul cinema (1,1)