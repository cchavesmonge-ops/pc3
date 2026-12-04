-- R2: top 3 carreras por monto
-- vista materializada: el cubo ya viene calculado
SELECT carrera, sum(monto) AS monto
FROM mv_cubo
GROUP BY carrera
ORDER BY monto DESC, carrera
LIMIT 3
