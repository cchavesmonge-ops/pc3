-- R2: top 3 carreras por monto
-- vista normal: recalcula el GROUP BY del cubo en cada consulta
SELECT carrera, sum(monto) AS monto
FROM v_cubo
GROUP BY carrera
ORDER BY monto DESC, carrera
LIMIT 3
