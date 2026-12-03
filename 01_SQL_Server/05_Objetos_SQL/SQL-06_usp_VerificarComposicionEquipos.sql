-- SQL-06 | Composición de equipos con cursor
-- Propósito: Clasificar cada equipo usando sus membresías vigentes.
-- Parámetros: @Fecha.
-- Definición única. Instalar mediante Instalar_Objetos.sql en modo sqlcmd.

CREATE PROCEDURE dbo.usp_VerificarComposicionEquipos
    @Fecha date = '20261127'
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @FinDia datetime2(0);
    DECLARE @Id int, @Equipo nvarchar(150), @Evento nvarchar(180), @Min int, @Max int, @Activos int;
    DECLARE @Condicion nvarchar(20);
    DECLARE @Reporte TABLE (
        idEquipo int PRIMARY KEY, equipo nvarchar(150), evento nvarchar(180),
        miembrosActivos int, minimo int, maximo int, plazasDisponibles int, condicion nvarchar(20)
    );

    BEGIN TRY
        IF @Fecha IS NULL OR @Fecha = CONVERT(date, '99991231', 112)
            THROW 51006, N'La fecha debe permitir calcular el inicio del día siguiente.', 1;
        SET @FinDia = DATEADD(day, 1, CONVERT(datetime2(0), @Fecha));

        -- El cursor toma el valor del límite al declararse.
        DECLARE equipos CURSOR LOCAL FAST_FORWARD FOR
            SELECT e.idEquipo, e.nombre, h.nombre, h.minimoIntegrantesEquipo, h.maximoIntegrantesEquipo
            FROM dbo.EQUIPO AS e
            JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
            WHERE e.fechaCreacion < @FinDia;

        OPEN equipos;
        FETCH NEXT FROM equipos INTO @Id, @Equipo, @Evento, @Min, @Max;
        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @Activos = COUNT(*) FROM dbo.MIEMBRO_EQUIPO AS m
            WHERE m.idEquipo = @Id AND m.fechaIngreso < @FinDia
              AND (m.fechaSalida IS NULL OR m.fechaSalida >= @FinDia);

            IF @Activos < @Min SET @Condicion = N'Bajo mínimo';
            ELSE IF @Activos > @Max SET @Condicion = N'Sobre máximo';
            ELSE SET @Condicion = N'Conforme';

            INSERT @Reporte VALUES (
                @Id, @Equipo, @Evento, @Activos, @Min, @Max,
                CASE WHEN @Activos < @Max THEN @Max - @Activos ELSE 0 END, @Condicion
            );
            FETCH NEXT FROM equipos INTO @Id, @Equipo, @Evento, @Min, @Max;
        END;
        CLOSE equipos;
        DEALLOCATE equipos;

        SELECT evento, idEquipo, equipo, miembrosActivos, minimo, maximo, plazasDisponibles, condicion
        FROM @Reporte ORDER BY evento, equipo, idEquipo;
    END TRY
    BEGIN CATCH
        IF CURSOR_STATUS('local', 'equipos') >= 0 CLOSE equipos;
        IF CURSOR_STATUS('local', 'equipos') >= -1 DEALLOCATE equipos;
        THROW;
    END CATCH;
END;
