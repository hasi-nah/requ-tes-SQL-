SELECT a.id_auteur, a.nom, a.prenom, COUNT(DISTINCT ec.id_livre) AS nombre_livres
FROM auteur a 
JOIN ecrire ec ON a.id_auteur = ec.id_auteur 
GROUP BY a.id_auteur, a.nom, a.prenom
HAVING COUNT (DISTINCT ec.id_livre) >=2;