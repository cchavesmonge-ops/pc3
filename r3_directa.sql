-- R3: % del monto de la sede Norte por modalidad
-- directa: agrupa sobre la tabla de hechos
SELECT modalidad, round(100.0 * sum(monto) / sum(sum(monto)) OVER (), 2) AS porcentaje
FROM matriculas
WHERE sede = 'Norte'
GROUP BY modalidad ORDER BY modalidad
