SELECT ex.code_barre, l.titre, c.libelle AS categorie
FROM exemplaire ex
JOIN livre l ON ex.id_livre = l.id_livre
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE ex.etat = 'mauvais';
