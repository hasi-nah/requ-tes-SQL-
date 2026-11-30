SELECT *
FROM Emprunt
WHERE date_emprunt >= '2020-10-01'
    AND date_emprunt < '2020-11-01'
ORDER BY date_emprunt ASC;