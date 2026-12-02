IF DB_NAME() COLLATE Latin1_General_100_BIN2 <> N'HackaHub_TB2_Consultas_Academicas'
    THROW 51000, N'Base incorrecta. Use HackaHub_TB2_Consultas_Academicas.', 1;

SET NOCOUNT ON;
IF OBJECT_ID(N'dbo.fn_CalcularPuntajeEvaluacion', N'FN') IS NULL
    THROW 51200, N'Instale primero la función y los procedimientos en la base aislada.', 1;

-- SQL-03, dos eventos con al menos cuatro participantes activos y ninguno con cien.
EXEC dbo.usp_ReporteParticipacionEventos @MinimoParticipantes = 4;
EXEC dbo.usp_ReporteParticipacionEventos @MinimoParticipantes = 100;
BEGIN TRY
    EXEC dbo.usp_ReporteParticipacionEventos @MinimoParticipantes = -1;
    THROW 51201, N'SQL-03 aceptó un mínimo inválido.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 51003 THROW;
    SELECT N'SQL-03' AS prueba, ERROR_NUMBER() AS rechazoEsperado;
END CATCH;

-- SQL-06, cinco conformes; comparar con SQL-05.
EXEC dbo.usp_VerificarComposicionEquipos @Fecha = '20261127';
BEGIN TRY
    EXEC dbo.usp_VerificarComposicionEquipos @Fecha = NULL;
    THROW 51202, N'SQL-06 aceptó una fecha nula.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 51006 THROW;
    SELECT N'SQL-06' AS prueba, ERROR_NUMBER() AS rechazoEsperado;
END CATCH;

-- SQL-09, una tardía autorizada y una ventana vacía.
EXEC dbo.usp_ReporteEntregasTardias;
EXEC dbo.usp_ReporteEntregasTardias @Desde = '20261201', @Hasta = '20261231';
BEGIN TRY
    EXEC dbo.usp_ReporteEntregasTardias @Desde = '20261231', @Hasta = '20261201';
    THROW 51203, N'SQL-09 aceptó un intervalo invertido.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 51009 THROW;
    SELECT N'SQL-09' AS prueba, ERROR_NUMBER() AS rechazoEsperado;
END CATCH;

-- SQL-12, IDs resueltos por filas reales del escenario.
DECLARE @Completa int, @Parcial int, @Inexistente int, @Esperado decimal(19, 6);
SELECT TOP (1) @Completa = ev.idEvaluacion
FROM dbo.EVALUACION AS ev JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = ev.idAsignacionJurado
JOIN dbo.PROYECTO AS p ON p.idProyecto = a.idProyecto
WHERE p.nombre = N'Pulso Hídrico' AND ev.estado = N'Finalizada'
ORDER BY ev.idEvaluacion;
SELECT @Parcial = ev.idEvaluacion
FROM dbo.EVALUACION AS ev JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = ev.idAsignacionJurado
JOIN dbo.PROYECTO AS p ON p.idProyecto = a.idProyecto
WHERE p.nombre = N'Ruta Incluyente' AND ev.estado = N'En curso';
SELECT TOP (1) @Inexistente = n FROM (VALUES (-1),(-2),(-3)) AS v(n)
WHERE NOT EXISTS (SELECT 1 FROM dbo.EVALUACION AS ev WHERE ev.idEvaluacion = v.n)
ORDER BY n;
SELECT @Esperado = SUM(CONVERT(decimal(19,6), cal.puntaje * c.ponderacion / 100.00))
FROM dbo.CALIFICACION_CRITERIO AS cal JOIN dbo.CRITERIO AS c ON c.idCriterio = cal.idCriterio
WHERE cal.idEvaluacion = @Completa;

IF @Completa IS NULL OR @Parcial IS NULL OR @Inexistente IS NULL OR @Esperado IS NULL
    THROW 51204, N'No se ubicaron los casos de control para SQL-12.', 1;
IF dbo.fn_CalcularPuntajeEvaluacion(@Completa) IS NULL
   OR dbo.fn_CalcularPuntajeEvaluacion(@Completa) <> @Esperado
   OR dbo.fn_CalcularPuntajeEvaluacion(@Parcial) IS NOT NULL
   OR dbo.fn_CalcularPuntajeEvaluacion(@Inexistente) IS NOT NULL
    THROW 51205, N'SQL-12 no cumple los controles esperados.', 1;
SELECT v.caso, v.idEvaluacion, dbo.fn_CalcularPuntajeEvaluacion(v.idEvaluacion) AS puntaje
FROM (VALUES (N'Completa', @Completa), (N'Parcial', @Parcial), (N'Inexistente', @Inexistente)) AS v(caso,idEvaluacion);

-- SQL-15, resultados esperados por proyecto y fase.
DECLARE @Auditoria TABLE (
    proyecto nvarchar(180), evento nvarchar(180), fase nvarchar(150), idResultado int,
    finalizadas int, completas int, incompletas int, registrado decimal(10,4),
    recalculado decimal(19,4), diferencia decimal(20,4), faltaResultado bit, faltanFinalizadas bit,
    dictamen nvarchar(60)
);
INSERT @Auditoria EXEC dbo.usp_AuditarResultadosConsolidados;
IF (SELECT COUNT(*) FROM @Auditoria) <> 6 OR EXISTS (
    SELECT 1 FROM @Auditoria
    WHERE dictamen <> N'Coincide' OR completas <> 2 OR incompletas <> 0 OR diferencia <> 0
)
    THROW 51206, N'SQL-15 no devolvió las seis coincidencias con dos jurados.', 1;
IF EXISTS (
    SELECT proyecto, fase, recalculado FROM @Auditoria
    EXCEPT
    SELECT v.proyecto, v.fase, v.puntaje FROM (VALUES
        (N'Pulso Hídrico', N'Prototipo', 80.2000), (N'Pulso Hídrico', N'Demostración', 83.2000),
        (N'Mapa de Cuenca', N'Prototipo', 76.2000), (N'Mapa de Cuenca', N'Demostración', 79.2000),
        (N'Ruta Incluyente', N'Prototipo', 82.2000), (N'Señal Clara', N'Prototipo', 78.2000)
    ) AS v(proyecto,fase,puntaje)
)
    THROW 51207, N'Algún puntaje esperado no corresponde a su proyecto y fase.', 1;
SELECT * FROM @Auditoria ORDER BY evento, proyecto, fase;


-- Controles académicos adicionales. No escriben datos persistentes.
DECLARE @EventoAusente int;
SELECT TOP (1) @EventoAusente=v.id FROM (VALUES (-1),(-2),(-3)) AS v(id)
WHERE NOT EXISTS (SELECT 1 FROM dbo.HACKATHON AS h WHERE h.idHackathon=v.id)
ORDER BY v.id;
IF @EventoAusente IS NULL THROW 51510,N'No se encontró un ID de control ausente.',1;
BEGIN TRY
    EXEC dbo.usp_ReporteEntregasTardias @IdHackathon=@EventoAusente;
    THROW 51511,N'SQL-09 aceptó un evento inexistente.',1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER()<>51010 THROW;
    SELECT N'Evento inexistente' AS prueba,ERROR_NUMBER() AS codigoEsperado;
END CATCH;
BEGIN TRY
    EXEC dbo.usp_VerificarComposicionEquipos @Fecha='99991231';
    THROW 51512,N'SQL-06 aceptó la fecha máxima.',1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER()<>51006 THROW;
    SELECT N'Fecha máxima de SQL-06' AS prueba,ERROR_NUMBER() AS codigoEsperado;
END CATCH;
EXEC dbo.usp_VerificarComposicionEquipos @Fecha='19000101';
EXEC dbo.usp_VerificarComposicionEquipos @Fecha='20261127';
