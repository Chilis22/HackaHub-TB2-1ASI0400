-- TRG-A | Control de cambios de calificación
-- Propósito: Impedir cambios efectivos cuando la evaluación está cerrada o tiene resultado.
-- Parámetros: Sin parámetros directos, usa INSERTED y DELETED.
-- Definición única. Instalar mediante Instalar_Objetos.sql en modo sqlcmd.

CREATE TRIGGER dbo.trg_ControlCalificaciones
ON dbo.CALIFICACION_CRITERIO
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Se revisan los valores anteriores y nuevos de todas las filas afectadas.
    IF EXISTS (
        SELECT 1
        FROM inserted AS i
        INNER JOIN deleted AS d ON d.idCalificacionCriterio = i.idCalificacionCriterio
        INNER JOIN dbo.EVALUACION AS ev ON ev.idEvaluacion IN (i.idEvaluacion, d.idEvaluacion)
        INNER JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = ev.idAsignacionJurado
        WHERE i.puntaje <> d.puntaje
          AND (ev.estado <> N'En curso' OR ev.fechaFinalizacion IS NOT NULL
               OR EXISTS (
                   SELECT 1 FROM dbo.RESULTADO AS r
                   WHERE r.idProyecto = a.idProyecto AND r.idFase = a.idFase
               ))
    )
    BEGIN
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW 51520, N'Solo se puede cambiar el puntaje de una evaluación en curso, sin cierre ni resultado.', 1;
    END;
END;
