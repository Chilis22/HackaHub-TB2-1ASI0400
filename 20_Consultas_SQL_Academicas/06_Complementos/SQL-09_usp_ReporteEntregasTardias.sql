-- SQL-09 | Entregas tardías
-- Propósito: Mostrar el retraso y verificar la participación del autorizador.
-- Parámetros: @IdHackathon, @Desde y @Hasta opcionales.
-- Definición única. Instalar mediante Instalar_Objetos.sql en modo sqlcmd.

CREATE PROCEDURE dbo.usp_ReporteEntregasTardias
    @IdHackathon int = NULL,
    @Desde datetime2(0) = NULL,
    @Hasta datetime2(0) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @Desde IS NOT NULL AND @Hasta IS NOT NULL AND @Desde > @Hasta
            THROW 51009, N'El inicio del intervalo supera el fin.', 1;
        IF @IdHackathon IS NOT NULL AND NOT EXISTS (
            SELECT 1 FROM dbo.HACKATHON WHERE idHackathon = @IdHackathon
        )
            THROW 51010, N'El evento indicado no existe.', 1;

        SELECT p.nombre AS proyecto, h.nombre AS evento, f.nombre AS fase, r.titulo AS requisito,
               en.numeroVersion, r.fechaLimite, en.fechaHoraEntrega,
               DATEDIFF_BIG(second, r.fechaLimite, en.fechaHoraEntrega) AS segundosRetraso,
               en.motivoExcepcion, en.idAutorizadoPor, pe.nombres AS autorizadorNombres,
               pe.apellidos AS autorizadorApellidos, en.fechaAutorizacionExcepcion,
               CASE WHEN en.idAutorizadoPor IS NULL THEN N'Sin autorizador'
                    WHEN ph.idParticipacion IS NULL THEN N'Autorizador fuera de contexto'
                    WHEN NULLIF(TRIM(en.motivoExcepcion), N'') IS NULL
                        OR en.fechaAutorizacionExcepcion IS NULL
                        OR en.fechaAutorizacionExcepcion > en.fechaHoraEntrega THEN N'Excepción incompleta o incoherente'
                    ELSE N'Autorizada' END AS controlAutorizacion
        FROM dbo.ENTREGA AS en
        JOIN dbo.PROYECTO AS p ON p.idProyecto = en.idProyecto
        JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
        JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
        JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = en.idRequisitoEntrega
        JOIN dbo.FASE AS f ON f.idFase = r.idFase AND f.idHackathon = h.idHackathon
        LEFT JOIN dbo.PARTICIPACION_HACKATHON AS ph
          ON ph.idParticipacion = en.idAutorizadoPor
            AND ph.idHackathon = h.idHackathon AND ph.tipoRol = N'Organizador'
        LEFT JOIN dbo.PERSONA AS pe ON pe.idPersona = ph.idPersona
        WHERE en.fechaHoraEntrega > r.fechaLimite
          AND (@IdHackathon IS NULL OR h.idHackathon = @IdHackathon)
          AND (@Desde IS NULL OR en.fechaHoraEntrega >= @Desde)
          AND (@Hasta IS NULL OR en.fechaHoraEntrega <= @Hasta)
        ORDER BY en.fechaHoraEntrega, en.idEntrega;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
