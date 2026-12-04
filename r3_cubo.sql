-- R3: % del monto de la sede Norte por modalidad
-- vista materializada: el cubo ya viene calculado
SELECT modalidad, round(100.0 * sum(monto) / sum(sum(monto)) OVER (), 2) AS porcentaje
FROM mv_cubo
WHERE sede = 'Norte'
GROUP BY modalidad ORDER BY modalidad
