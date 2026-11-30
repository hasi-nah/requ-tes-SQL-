SELECT *
FROM Livre 
WHERE id_categorie = 3
    AND annee_publication > 2000
ORDER BY annee_publication ASC;