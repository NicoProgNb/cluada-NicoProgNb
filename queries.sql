SELECT
    visite.date_visite,
    employe.nom,
    employe.prenom,
    visiteur.nom,
    visiteur.societe,
    visite.motif
FROM visite
JOIN employe  ON employe.id  = visite.employe_id
JOIN visiteur ON visiteur.id = visite.visiteur_id
ORDER BY visite.date_visite;

SELECT
    employe.nom,
    employe.prenom,
    COUNT(visite.id) AS nb_visites
FROM employe
LEFT JOIN visite ON visite.employe_id = employe.id
GROUP BY employe.id, employe.nom, employe.prenom
ORDER BY nb_visites DESC;