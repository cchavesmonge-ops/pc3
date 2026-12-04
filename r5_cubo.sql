-- R5: acumulado mes a mes de la sede Norte
-- vista materializada: el cubo ya viene calculado
SELECT mes, sum(monto) OVER (ORDER BY mes) AS acumulado FROM (
  SELECT mes, sum(monto) AS monto
  FROM mv_cubo
  WHERE sede = 'Norte'
  GROUP BY mes
) m
ORDER BY mes
