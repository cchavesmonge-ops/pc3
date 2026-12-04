-- R4: variación % mensual del monto de la carrera Electrica
-- directa: agrupa sobre la tabla de hechos
SELECT mes, variacion_pct FROM (
  SELECT mes, round(100.0 * (monto - lag(monto) OVER (ORDER BY mes)) / lag(monto) OVER (ORDER BY mes), 2) AS variacion_pct
  FROM (
    SELECT date_trunc('month', fecha)::date AS mes, sum(monto) AS monto
    FROM matriculas
    WHERE carrera = 'Electrica'
    GROUP BY 1
  ) m
) v
WHERE variacion_pct IS NOT NULL
ORDER BY mes
