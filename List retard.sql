SELECT
  e.nom        AS nom_etudiant,
  e.prenom     AS prenom_etudiant,
  a.date_absence,
  a.minutes_retard,
  a.justifie
FROM absence a
JOIN etudiant e
  ON e.id_etudiant = a.id_etudiant
WHERE a.justifie = 0           
  AND a.minutes_retard > 10    
ORDER BY a.minutes_retard DESC;  
