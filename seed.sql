-- Active: 1796812224071@@127.0.0.1@5432@demo
INSERT INTO visiteur (nom, prenom, societe) VALUES
    ('Martin', 'Sophie', 'societe1'),
    ('Durand', 'Paul', 'societe2'),
    ('Leroy', 'Emma', 'societe3'),
    ('Duroy', 'Michel', 'societe4'),
    ('Lerand', 'Jack', 'societe5');
    

INSERT INTO visite (employe_id, visiteur_id, date_visite, motif) VALUES
     (1, 1, '2026-12-01 09:30:00', 'réunion'),
    (2, 2, '2026-12-01 14:00:00', 'entretien'),
    (1, 3, '2026-12-02 10:15:00', 'livraison'),
    (3, 1, '2026-12-02 15:30:00', 'autre'),
    (2, 3, '2026-12-03 11:00:00', 'réunion'),
    (1, 1, '2026-12-04 09:00:00', 'réunion'),
    (2, 2, '2026-12-04 16:00:00', 'entretien'),
    (1, 3, '2026-12-07 10:30:00', 'livraison'),
    (3, 1, '2026-12-08 14:15:00', 'autre'),
    (2, 3, '2026-12-09 11:45:00', 'réunion');