SELECT l.*
FROM livre l
LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
LEFT JOIN emprunt em ON ex.id_exemplaire = em.id_exemplaire
WHERE em.id_emprunt IS NULL;