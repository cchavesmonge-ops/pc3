-- R2: top 3 carreras por monto
-- directa: agrupa sobre la tabla de hechos
SELECT carrera, sum(monto) AS monto
FROM matriculas
GROUP BY carrera
ORDER BY monto DESC, carrera
LIMIT 3
