-- R3: % del monto de la sede Norte por modalidad
-- vista normal: recalcula el GROUP BY del cubo en cada consulta
SELECT modalidad, round(100.0 * sum(monto) / sum(sum(monto)) OVER (), 2) AS porcentaje
FROM v_cubo
WHERE sede = 'Norte'
GROUP BY modalidad ORDER BY modalidad
