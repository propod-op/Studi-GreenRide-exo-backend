SELECT
 conducteur_id,
 date_trajet,
 COUNT(conducteur_id) AS daymissions
FROM greenride.trajet
WHERE date_trajet >= CURRENT_DATE
  AND date_trajet <  CURRENT_DATE + INTERVAL '1 day';