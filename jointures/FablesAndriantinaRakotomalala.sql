SELECT l.*
FROM livre l
JOIN ecrire ec ON l.id_livre = ec.id_livre
JOIN auteur a ON ec.id_auteur = a.id_auteur
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE a.nom = 'Rakotomalala'
    AND a.prenom = 'Andriantina';
    AND c.libelle ILIKE 'FAble%';