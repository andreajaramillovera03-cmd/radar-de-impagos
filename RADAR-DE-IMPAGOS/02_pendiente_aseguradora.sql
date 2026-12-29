USE radar_impagos;
SELECT Aseguradora, SUM(Importe_EUR) AS pendiente
FROM reclamaciones
WHERE Estado <> 'Pagada'
GROUP BY Aseguradora
ORDER BY pendiente DESC;