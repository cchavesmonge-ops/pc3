-- R5: acumulado mes a mes de la sede Norte
-- directa: agrupa sobre la tabla de hechos
SELECT mes, sum(monto) OVER (ORDER BY mes) AS acumulado FROM (
  SELECT date_trunc('month', fecha)::date AS mes, sum(monto) AS monto
  FROM matriculas
  WHERE sede = 'Norte'
  GROUP BY 1
) m
ORDER BY mes
