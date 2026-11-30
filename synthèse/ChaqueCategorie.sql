SELECT c.libelle AS categorie,
       COUNT(DISTINCT l.id_livre) AS nombre_livres,
       COUNT(DISTINCT ex.id_exemplaire) AS nombre_exemplaires,
       COUNT(DISTINCT em.id_emprunt) AS nombre_emprunts
FROM categorie c
LEFT JOIN livre l ON c.id_categorie = l.id_categorie
LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
LEFT JOIN emprunt em ON ex.id_exemplaire = em.id_exemplaire
GROUP BY c.id_categorie, c.libelle;