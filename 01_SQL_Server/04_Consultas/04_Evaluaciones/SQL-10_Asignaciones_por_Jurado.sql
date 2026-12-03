-- SQL-10 | Asignaciones por jurado
-- Propósito: Contamos cuántas asignaciones tiene cada jurado por evento y fase.
-- Parámetros: Ninguno.

SELECT h.idHackathon, h.nombre AS evento, f.idFase, f.nombre AS fase,
       ph.idParticipacion AS idParticipacionJurado, pe.nombres, pe.apellidos,
       COUNT(*) AS asignaciones
FROM dbo.ASIGNACION_JURADO AS a
JOIN dbo.PARTICIPACION_HACKATHON AS ph ON ph.idParticipacion = a.idParticipacionJurado AND ph.tipoRol = N'Jurado'
JOIN dbo.PERSONA AS pe ON pe.idPersona = ph.idPersona
JOIN dbo.FASE AS f ON f.idFase = a.idFase AND f.idHackathon = ph.idHackathon
JOIN dbo.HACKATHON AS h ON h.idHackathon = f.idHackathon
GROUP BY h.idHackathon, h.nombre, f.idFase, f.nombre, f.orden, ph.idParticipacion, pe.nombres, pe.apellidos
ORDER BY h.nombre, h.idHackathon, f.orden, ph.idParticipacion;
