-- SQL-03 | Eventos con participación mínima
-- Propósito: Mostrar eventos con suficientes participantes activos.
-- Parámetros: @MinimoParticipantes.
-- Definición única. Instalar mediante Instalar_Objetos.sql en modo sqlcmd.

CREATE PROCEDURE dbo.usp_ReporteParticipacionEventos
    @MinimoParticipantes int
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @MinimoParticipantes IS NULL OR @MinimoParticipantes < 0
            THROW 51003, N'El mínimo de participantes debe ser un entero no negativo.', 1;

        SELECT h.idHackathon, h.nombre AS evento,
               COUNT(ph.idParticipacion) AS participantesActivos,
               (SELECT COUNT(*)
                FROM dbo.EQUIPO AS e
                INNER JOIN dbo.PROYECTO AS p ON p.idEquipo = e.idEquipo
                WHERE e.idHackathon = h.idHackathon) AS proyectosRegistrados
        FROM dbo.HACKATHON AS h
        LEFT JOIN dbo.PARTICIPACION_HACKATHON AS ph
          ON ph.idHackathon = h.idHackathon AND ph.tipoRol = N'Participante' AND ph.estado = N'Activa'
        GROUP BY h.idHackathon, h.nombre
        HAVING COUNT(ph.idParticipacion) >= @MinimoParticipantes
        ORDER BY participantesActivos DESC, evento, h.idHackathon;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
