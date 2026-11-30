SELECT ad.id_adherent, ad.nom, ad.prenom, COUNT(em.id_emprunt) AS emprunts_en_cours
FROM adherent ad
JOIN emprunt em ON ad.id_adherent = em.id_adherent
WHERE em.date_retour IS NULL
GROUP BY ad.id_adherent, ad.nom, ad.prenom
HAVING COUNT(em.id_emprunt) > 1;