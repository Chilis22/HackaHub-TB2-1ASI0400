-- SQL-12 | Cálculo ponderado por evaluación
-- Propósito: Calculamos el puntaje de una evaluación completa según los pesos de su rúbrica.
-- Parámetros: @IdEvaluacion, resuelto del lote o elegido por el estudiante.

SET NOCOUNT ON;
DECLARE @NoExiste int;
SELECT TOP (1) @NoExiste=n FROM (VALUES(-1),(-2),(-3)) AS v(n)
WHERE NOT EXISTS(SELECT 1 FROM dbo.EVALUACION WHERE idEvaluacion=v.n) ORDER BY n;
SELECT p.nombre AS proyecto, f.nombre AS fase, ev.estado, ev.idEvaluacion,
    dbo.fn_CalcularPuntajeEvaluacion(ev.idEvaluacion) AS puntajePonderado
FROM dbo.EVALUACION ev JOIN dbo.ASIGNACION_JURADO a ON a.idAsignacionJurado=ev.idAsignacionJurado
JOIN dbo.PROYECTO p ON p.idProyecto=a.idProyecto JOIN dbo.FASE f ON f.idFase=a.idFase
WHERE (p.nombre=N'Pulso Hídrico' AND f.nombre=N'Prototipo' AND ev.estado=N'Finalizada')
   OR (p.nombre=N'Ruta Incluyente' AND ev.estado=N'En curso')
UNION ALL SELECT N'-',N'-',N'Inexistente',@NoExiste,dbo.fn_CalcularPuntajeEvaluacion(@NoExiste);
