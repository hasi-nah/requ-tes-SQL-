SELECT em.date_emprunt, l.titre, em.date_retour
FROM emprunt em 
JOIN adherent ad ON em.id_adherent = ad.id_adherent
JOIN exemplaire ex ON em.id_exemplaire = ex.id_exemplaire
JOIN livre l ON ex.id_livre = l.id_livre
WHERE ad.nom = 'Rasoanaivo'
    AND ad.prenom = 'Lova'
ORDER BY em.date_emprunt DESC; 