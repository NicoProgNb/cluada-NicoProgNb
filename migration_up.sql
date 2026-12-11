-- ====================
-- Creation des types : 
-- ====================
CREATE TYPE motif AS ENUM ('réunion', 'entretien', 'livraison', 'autre');

-- =====================
-- Creation des tables : 
-- =====================
CREATE TABLE visiteur (
    id        SERIAL PRIMARY KEY,
    nom       VARCHAR(50) NOT NULL,
    prenom    VARCHAR(50) NOT NULL,
    societe   VARCHAR(50) NOT NULL
);

CREATE TABLE visite (
    id            SERIAL PRIMARY KEY,
    employe_id    INTEGER NOT NULL REFERENCES employe(id) ON DELETE CASCADE,
    visiteur_id   INTEGER NOT NULL REFERENCES visiteur(id) ON DELETE CASCADE,
    date_visite   TIMESTAMP NOT NULL DEFAULT NOW(),
    motif         NOT NULL DEFAULT 'autre'
);