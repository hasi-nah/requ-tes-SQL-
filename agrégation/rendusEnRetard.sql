SELECT ad.id_adherent , ad.nom, ad.prenom, COUNT (em.id_emprunt) AS emprunts_en_retard
FROM adhernet ad 
JOIN emprunt em ON ad.id_adherent = em.id_adherent
WHERE em.date_retour IS NOT NULL 
    AND em.date_retour > em.date_retour_prevue
GROUP BY ad.id_adherent, ad.nom, ad.prenom
GROUP BY emprunts_en_retard DESC; 