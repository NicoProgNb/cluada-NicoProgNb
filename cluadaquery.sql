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
SELECT employe.nom, employe.prenom, SUM(transaction_cafe.prix_centimes) /100  AS "prix_en_euro"
FROM employe
LEFT JOIN transaction_cafe ON transaction_cafe.employe_id = employe.id
GROUP BY employe.id
ORDER BY prix_en_euro DESC;

-- 06
SELECT employe.nom, employe.prenom, transaction_cafe.horodatage::date, COUNT(transaction_cafe.boisson)
FROM employe 
JOIN transaction_cafe ON transaction_cafe.employe_id = employe.id
GROUP BY employe.id, transaction_cafe.horodatage::date
HAVING COUNT(transaction_cafe.boisson) > 4
ORDER BY horodatage::date;

-- 07
SELECT employe.nom, employe.prenom, transaction_cafe.horodatage::time, transaction_cafe.boisson
FROM employe 
JOIN transaction_cafe ON transaction_cafe.employe_id = employe.id
WHERE employe.nom = 'Petit' AND employe.prenom = 'Marc'
ORDER BY transaction_cafe.boisson;

-- 08
SELECT employe.nom, employe.prenom, sens, horodatage
FROM badgeage
JOIN employe ON employe.id = badgeage.employe_id
WHERE horodatage::time > '21:00:00'
ORDER BY horodatage::date;

-- 09
SELECT employe.nom, employe.prenom, sens, porte, horodatage
FROM badgeage
JOIN employe ON employe.id = badgeage.employe_id
WHERE horodatage::time > '21:00:00' AND sens ='entree'
ORDER BY horodatage::date;

-- 10
SELECT employe.nom, employe.prenom, conge.date_debut, horodatage, conge.date_fin
FROM badgeage
JOIN employe ON employe.id = badgeage.employe_id
JOIN conge ON conge.employe_id = employe.id
WHERE horodatage::time > '21:00:00' AND sens ='entree'
ORDER BY horodatage::date;

-- 11
SELECT employe.nom, employe.prenom, conge.date_debut AS "Début_Vacances", transaction_cafe.boisson, transaction_cafe.horodatage AS "horodatage_café", conge.date_fin AS "Fin_Vacances"
FROM badgeage
JOIN employe ON employe.id = badgeage.employe_id
JOIN conge ON conge.employe_id = employe.id
JOIN transaction_cafe ON transaction_cafe.employe_id = employe.id
WHERE transaction_cafe.horodatage::time > '21:00:00'
ORDER BY badgeage.horodatage::date;

-- 12
SELECT employe.nom, employe.prenom, acces_parking.horodatage
FROM employe
JOIN acces_parking ON acces_parking.employe_id = employe.id
WHERE acces_parking.horodatage::time > '21:00:00' AND acces_parking.horodatage BETWEEN '2026-06-15' AND '2026-06-26'
ORDER BY acces_parking.horodatage::date;

-- 13
SELECT employe.nom, employe.prenom, badgeage.horodatage AS "horodatage_badgeage", badgeage.porte
FROM employe
JOIN badgeage ON badgeage.employe_id = employe.id
WHERE employe.nom = 'Weber' AND employe.prenom = 'Julien'
ORDER BY badgeage.horodatage;

