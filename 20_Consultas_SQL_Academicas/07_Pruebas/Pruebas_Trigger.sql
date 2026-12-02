-- Ejecutar un caso por conexión sqlcmd. Los positivos se revierten deliberadamente.
:ON ERROR EXIT
IF DB_NAME() COLLATE Latin1_General_100_BIN2 <> N'HackaHub_TB2_Consultas_Academicas'
    THROW 51500, N'Use exclusivamente la base académica aislada.', 1;

SET NOCOUNT ON;
IF @@TRANCOUNT<>0 OR OBJECT_ID(N'dbo.trg_ControlCalificaciones',N'TR') IS NULL
    THROW 51530,N'Use una conexión nueva con el trigger académico instalado.',1;
IF EXISTS (SELECT 1 FROM sys.triggers WHERE parent_id=OBJECT_ID(N'dbo.CALIFICACION_CRITERIO')
           AND name<>N'trg_ControlCalificaciones')
    THROW 51531,N'Aísle el trigger académico.',1;

DECLARE @Caso varchar(20)='$(CASO)';
IF @Caso NOT IN ('valido','no_op','observacion','cerrada','resultado','mixto')
    THROW 51532,N'Caso no reconocido.',1;

DECLARE @Abierta int,@Cerrada int,@Proyecto int,@Fase int;
SELECT @Abierta=cal.idCalificacionCriterio,@Proyecto=a.idProyecto,@Fase=a.idFase
FROM dbo.CALIFICACION_CRITERIO AS cal
JOIN dbo.EVALUACION AS ev ON ev.idEvaluacion=cal.idEvaluacion
JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado=ev.idAsignacionJurado
JOIN dbo.PROYECTO AS p ON p.idProyecto=a.idProyecto
JOIN dbo.FASE AS f ON f.idFase=a.idFase
WHERE ev.estado=N'En curso' AND p.nombre=N'Ruta Incluyente' AND f.nombre=N'Demostración';
SELECT TOP (1) @Cerrada=cal.idCalificacionCriterio
FROM dbo.CALIFICACION_CRITERIO AS cal
JOIN dbo.EVALUACION AS ev ON ev.idEvaluacion=cal.idEvaluacion
WHERE ev.estado=N'Finalizada' ORDER BY cal.idCalificacionCriterio;

IF @Abierta IS NULL OR @Cerrada IS NULL OR EXISTS (
    SELECT 1 FROM dbo.RESULTADO WHERE idProyecto=@Proyecto AND idFase=@Fase
) THROW 51533,N'Faltan las filas de prueba del lote aprobado.',1;

BEGIN TRY
    BEGIN TRANSACTION;

    IF @Caso='valido'
        UPDATE dbo.CALIFICACION_CRITERIO SET puntaje=puntaje+1 WHERE idCalificacionCriterio=@Abierta;
    ELSE IF @Caso='no_op'
        UPDATE dbo.CALIFICACION_CRITERIO SET puntaje=puntaje WHERE idCalificacionCriterio=@Cerrada;
    ELSE IF @Caso='observacion'
        UPDATE dbo.CALIFICACION_CRITERIO SET observacion=N'Prueba temporal' WHERE idCalificacionCriterio=@Cerrada;
    ELSE IF @Caso='cerrada'
        UPDATE dbo.CALIFICACION_CRITERIO SET puntaje=puntaje+1 WHERE idCalificacionCriterio=@Cerrada;
    ELSE IF @Caso='resultado'
    BEGIN
        INSERT dbo.RESULTADO (idProyecto,idFase,puntajeConsolidado,fechaConsolidacion,estado)
        VALUES (@Proyecto,@Fase,80.0000,'20261127',N'Consolidado');
        UPDATE dbo.CALIFICACION_CRITERIO SET puntaje=puntaje+1 WHERE idCalificacionCriterio=@Abierta;
    END
    ELSE IF @Caso='mixto'
        UPDATE dbo.CALIFICACION_CRITERIO SET puntaje=puntaje+1
        WHERE idCalificacionCriterio IN (@Abierta,@Cerrada);

    IF @Caso IN ('cerrada','resultado','mixto')
        THROW 51534,N'La operación debía ser rechazada.',1;
    SELECT @Caso AS caso,idCalificacionCriterio,puntaje,observacion
    FROM dbo.CALIFICACION_CRITERIO WHERE idCalificacionCriterio IN (@Abierta,@Cerrada);
    ROLLBACK TRANSACTION;
    SELECT @@TRANCOUNT AS transacciones;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
