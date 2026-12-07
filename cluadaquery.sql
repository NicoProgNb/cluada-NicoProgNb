-- 05 Phase 1 & 2 — L'audit, puis l'enquête
-- 01
SELECT employe.nom, service.nom
FROM employe
JOIN service ON service.id = employe.service_id
ORDER BY service.nom, employe.nom;

-- 02
