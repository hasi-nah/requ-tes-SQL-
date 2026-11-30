SELECT a.id_auteur, a.nom, a.prenom, COUNT(DISTINCT l.id_livre) AS nombre_fables
FROM auteur a
JOIN ecrire ec ON a.id_auteur = ec.id_auteur
JOIN livre l ON ec.id_livre = l.id_livre
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE c.libelle ILIKE 'Fable%'
GROUP BY a.id_auteur, a.nom, a.prenom;