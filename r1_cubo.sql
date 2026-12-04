-- R1: monto por mes de la sede Norte
-- vista materializada: el cubo ya viene calculado
SELECT mes, sum(monto) AS monto
FROM mv_cubo
WHERE sede = 'Norte'
GROUP BY 1 ORDER BY 1
