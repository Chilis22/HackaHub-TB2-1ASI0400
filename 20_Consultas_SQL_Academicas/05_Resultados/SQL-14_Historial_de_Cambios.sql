-- SQL-14 | Historial de cambios
-- Propósito: Consultamos los ajustes y cierres registrados en el historial de evaluaciones.
-- Parámetros: Ninguno.

SELECT he.idHistorialEvaluacion, p.nombre AS proyecto, f.nombre AS fase, ev.idEvaluacion,
       c.nombre AS criterio, ph.idParticipacion AS idResponsable, pe.nombres, pe.apellidos,
       he.tipoCambio, he.campoModificado, he.valorAnterior, he.valorNuevo, he.fechaCambio, he.motivoCambio
FROM dbo.HISTORIAL_EVALUACION AS he
JOIN dbo.EVALUACION AS ev ON ev.idEvaluacion = he.idEvaluacion
JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = ev.idAsignacionJurado
JOIN dbo.PROYECTO AS p ON p.idProyecto = a.idProyecto
JOIN dbo.FASE AS f ON f.idFase = a.idFase
LEFT JOIN dbo.CRITERIO AS c ON c.idCriterio = he.idCriterio
JOIN dbo.PARTICIPACION_HACKATHON AS ph ON ph.idParticipacion = he.idResponsable
JOIN dbo.PERSONA AS pe ON pe.idPersona = ph.idPersona
ORDER BY he.fechaCambio, he.idHistorialEvaluacion;
