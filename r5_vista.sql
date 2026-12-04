-- R5: acumulado mes a mes de la sede Norte
-- vista normal: recalcula el GROUP BY del cubo en cada consulta
SELECT mes, sum(monto) OVER (ORDER BY mes) AS acumulado FROM (
  SELECT mes, sum(monto) AS monto
  FROM v_cubo
  WHERE sede = 'Norte'
  GROUP BY mes
) m
ORDER BY mes
