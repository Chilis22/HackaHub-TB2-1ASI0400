-- SQL-02 | Participaciones por rol
-- Propósito: Contamos las participaciones por evento y rol para distinguir las registradas de las activas.
-- Parámetros: Ninguno.

SELECT h.idHackathon, h.nombre AS evento, ph.tipoRol,
       COUNT(*) AS participacionesRegistradas,
       SUM(CASE WHEN ph.estado = N'Activa' THEN 1 ELSE 0 END) AS participacionesActivas
FROM dbo.HACKATHON AS h
JOIN dbo.PARTICIPACION_HACKATHON AS ph ON ph.idHackathon = h.idHackathon
GROUP BY h.idHackathon, h.nombre, ph.tipoRol
ORDER BY h.nombre, h.idHackathon, ph.tipoRol;
