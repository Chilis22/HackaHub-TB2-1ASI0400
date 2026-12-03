-- SQL-11 | Evaluaciones pendientes y en curso
-- Propósito: Identificamos las evaluaciones que aún requieren atención del jurado.
-- Parámetros: Ninguno.

SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, a.idAsignacionJurado,
       ph.idParticipacion AS idParticipacionJurado, pe.nombres, pe.apellidos,
       ev.idEvaluacion, COALESCE(ev.estado, N'Sin evaluación') AS estadoRevision,
       a.fechaAsignacion, ev.fechaInicio
FROM dbo.ASIGNACION_JURADO AS a
JOIN dbo.PROYECTO AS p ON p.idProyecto = a.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.FASE AS f ON f.idFase = a.idFase AND f.idHackathon = h.idHackathon
JOIN dbo.PARTICIPACION_HACKATHON AS ph ON ph.idParticipacion = a.idParticipacionJurado
    AND ph.idHackathon = h.idHackathon AND ph.tipoRol = N'Jurado'
JOIN dbo.PERSONA AS pe ON pe.idPersona = ph.idPersona
LEFT JOIN dbo.EVALUACION AS ev ON ev.idAsignacionJurado = a.idAsignacionJurado
WHERE ev.idEvaluacion IS NULL OR ev.estado IN (N'Pendiente', N'En curso')
ORDER BY h.nombre, p.nombre, f.orden, a.idAsignacionJurado;
