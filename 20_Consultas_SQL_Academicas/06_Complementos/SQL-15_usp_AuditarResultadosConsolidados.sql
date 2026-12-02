-- SQL-15 | Auditoría de resultados consolidados
-- Propósito: Comparar resultados registrados con promedios de evaluaciones finalizadas.
-- Parámetros: Ninguno.
-- Definición única. Instalar mediante Instalar_Objetos.sql en modo sqlcmd.

CREATE PROCEDURE dbo.usp_AuditarResultadosConsolidados
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        -- Primero se obtiene un puntaje por evaluación finalizada.
        -- COUNT(puntaje) excluye los NULL; COUNT(*) permite detectar los incompletos.
        DECLARE @Promedios TABLE (
            idProyecto int, idFase int, finalizadas int, completas int, promedio decimal(19,4)
        );

        INSERT INTO @Promedios (idProyecto, idFase, finalizadas, completas, promedio)
        SELECT datos.idProyecto, datos.idFase, COUNT(*), COUNT(datos.puntaje),
               CONVERT(decimal(19,4), ROUND(AVG(datos.puntaje), 4))
        FROM (
            SELECT a.idProyecto, a.idFase,
                   dbo.fn_CalcularPuntajeEvaluacion(ev.idEvaluacion) AS puntaje
            FROM dbo.EVALUACION AS ev
            INNER JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = ev.idAsignacionJurado
            WHERE ev.estado = N'Finalizada'
        ) AS datos
        GROUP BY datos.idProyecto, datos.idFase;

        SELECT p.nombre AS proyecto, h.nombre AS evento, f.nombre AS fase, r.idResultado,
               COALESCE(a.finalizadas, 0) AS finalizadas, COALESCE(a.completas, 0) AS completas,
               COALESCE(a.finalizadas - a.completas, 0) AS incompletas,
               r.puntajeConsolidado AS registrado,
               CASE WHEN a.finalizadas = a.completas THEN a.promedio END AS recalculado,
               CASE WHEN a.finalizadas = a.completas AND r.idResultado IS NOT NULL
                    THEN CONVERT(decimal(20, 4), a.promedio - r.puntajeConsolidado) END AS diferencia,
               CONVERT(bit, CASE WHEN r.idResultado IS NULL THEN 1 ELSE 0 END) AS faltaResultado,
               CONVERT(bit, CASE WHEN a.idProyecto IS NULL THEN 1 ELSE 0 END) AS faltanFinalizadas,
               CASE WHEN a.finalizadas > a.completas THEN N'Finalizadas incompletas'
                    WHEN r.idResultado IS NULL THEN N'Finalizadas sin resultado'
                    WHEN a.idProyecto IS NULL THEN N'Resultado sin finalizadas'
                    WHEN a.promedio <> r.puntajeConsolidado THEN N'Diferencia'
                    ELSE N'Coincide' END AS dictamen
        FROM @Promedios AS a
        FULL OUTER JOIN dbo.RESULTADO AS r ON r.idProyecto = a.idProyecto AND r.idFase = a.idFase
        JOIN dbo.PROYECTO AS p ON p.idProyecto = COALESCE(a.idProyecto, r.idProyecto)
        JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
        JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
        JOIN dbo.FASE AS f ON f.idFase = COALESCE(a.idFase, r.idFase)
        ORDER BY h.nombre, h.idHackathon, p.nombre, p.idProyecto, f.orden, f.idFase;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
