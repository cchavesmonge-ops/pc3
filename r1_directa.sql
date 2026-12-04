-- R1: monto por mes de la sede Norte
-- directa: agrupa sobre la tabla de hechos
SELECT date_trunc('month', fecha)::date AS mes, sum(monto) AS monto
FROM matriculas
WHERE sede = 'Norte'
GROUP BY 1 ORDER BY 1
