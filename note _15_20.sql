SELECT
  n.valeur,
  n.date_publication,
  e.nom   AS etu_nom,
  e.prenom AS etu_prenom,
  ens.email AS email_enseignant
FROM note n
JOIN etudiant  e   ON e.id_etudiant   = n.id_etudiant
JOIN enseignant ens ON ens.id_enseignant = n.id_enseignant
WHERE n.valeur BETWEEN 15 AND 20
  AND YEAR(n.date_publication) in (1999,2000)
ORDER BY n.valeur DESC, n.date_publication DESC;
