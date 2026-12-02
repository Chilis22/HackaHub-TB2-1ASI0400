-- SQL-04 | Integrantes de equipos
-- Propósito: Mostramos quiénes integran cada equipo y qué proyecto presentan.
-- Parámetros: Ninguno.

SELECT h.nombre AS evento, e.idEquipo, e.nombre AS equipo, p.nombre AS proyecto,
       r.nombre AS reto, m.idMiembroEquipo, pe.nombres, pe.apellidos, m.rolEquipo
FROM dbo.EQUIPO AS e
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
LEFT JOIN dbo.PROYECTO AS p ON p.idEquipo = e.idEquipo
LEFT JOIN dbo.RETO AS r ON r.idReto = p.idReto AND r.idHackathon = h.idHackathon
LEFT JOIN dbo.MIEMBRO_EQUIPO AS m ON m.idEquipo = e.idEquipo
LEFT JOIN dbo.PARTICIPACION_HACKATHON AS ph ON ph.idParticipacion = m.idParticipacion
    AND ph.idHackathon = h.idHackathon
LEFT JOIN dbo.PERSONA AS pe ON pe.idPersona = ph.idPersona
ORDER BY h.nombre, e.nombre, e.idEquipo, m.idMiembroEquipo;
