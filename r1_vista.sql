-- R1: monto por mes de la sede Norte
-- vista normal: recalcula el GROUP BY del cubo en cada consulta
SELECT mes, sum(monto) AS monto
FROM v_cubo
WHERE sede = 'Norte'
GROUP BY 1 ORDER BY 1
