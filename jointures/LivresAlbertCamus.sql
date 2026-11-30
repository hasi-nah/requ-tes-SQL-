SELECT l.*, c.libelle As categorie 
FROM livre l
JOIN ecrire ec ON l.id_livre = ec.id_livre
JOIN auteur a ON ec.id_auteur = a.id_auteur
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE a.nom = 'Camus'
    AND a.prenom = 'Albert';