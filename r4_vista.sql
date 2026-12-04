-- R4: variación % mensual del monto de la carrera Electrica
-- vista normal: recalcula el GROUP BY del cubo en cada consulta
SELECT mes, variacion_pct FROM (
  SELECT mes, round(100.0 * (monto - lag(monto) OVER (ORDER BY mes)) / lag(monto) OVER (ORDER BY mes), 2) AS variacion_pct
  FROM (
    SELECT mes, sum(monto) AS monto
    FROM v_cubo
    WHERE carrera = 'Electrica'
    GROUP BY mes
  ) m
) v
WHERE variacion_pct IS NOT NULL
ORDER BY mes
