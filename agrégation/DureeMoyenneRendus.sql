SELECT c.libellel AS categorie,
    ROUND(AVG((em.date_retour - em.date_emprunt))::numeric, 1)AS duree_moyenne
FROM categorie c
JOIN livre l ON c.id_categorie = l.id_categorie
JOIN exemplaire ex ON l.id_livre = ex.id_livre
JOIN emprunt em ON ex.id_exemplaire = em.id_exemplaire
WHERE em.date_retour IS NOT NULL
GROUP BY c.id_categorie, c.libelle;