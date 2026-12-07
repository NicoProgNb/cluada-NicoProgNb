-- 05 Phase 1 & 2 — L'audit, puis l'enquête
-- 01
SELECT employe.nom, service.nom
FROM employe
JOIN service ON service.id = employe.service_id
ORDER BY service.nom, employe.nom;

-- 02
SELECT DISTINCT service.nom, COUNT(employe.nom) AS "qte-employé"
FROM employe
JOIN service ON service.id = employe.service_id
GROUP BY service.nom;

-- 03
SELECT SUM(prix_centimes) / 100 AS "chiffreAffaire_Euro"
FROM transaction_cafe

-- 04
SELECT DISTINCT boisson, COUNT(boisson) AS "qte_boisson"
FROM transaction_cafe
GROUP BY boisson
ORDER BY qte_boisson DESC;

-- 05
SELECT nom, prenom, 
FROM employe
JOIN ON
;