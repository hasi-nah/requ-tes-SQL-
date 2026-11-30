SELECT l.id_auteur, l.titre, COUNT(em.id_emprunt) AS total_emprunts
FROM livre l 
JOIN exemplaire ex  ON l.id_livre = ex.id_livre  
JOIN emprunt em  ON ex.id_exemplaire = em.id_exemplaire 
GROUP BY l.id_livre, l.titre
ORDER BY total_emprunts DESC
LIMIT 5; 