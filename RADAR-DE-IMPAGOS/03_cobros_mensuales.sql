-- Cobrado por mes (meses cerrados)
SELECT DATE_FORMAT(Fecha_cobro, '%Y-%m') AS mes,
       SUM(Importe_EUR) AS cobrado
FROM reclamaciones
WHERE Estado = 'Pagada' AND Fecha_cobro < '2026-12-01'
GROUP BY mes
ORDER BY mes;