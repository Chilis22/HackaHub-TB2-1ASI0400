-- HackaHub TB2 | Corrección 1 | Verificación en SQL Server.
-- Ejecutar conectado a HackaHub con la corrección 1 ya aplicada en dbo.
-- Inserta solo datos sintéticos en una transacción y revierte todas sus filas.
-- SQL Server puede consumir valores IDENTITY incluso tras el ROLLBACK.

SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub'
    THROW 51001, N'Seleccione la base HackaHub antes de ejecutar.', 1;

IF @@TRANCOUNT <> 0 OR (@@OPTIONS & 2) = 2
    THROW 51002, N'Ejecute sin transacción abierta y con IMPLICIT_TRANSACTIONS OFF.', 1;

SET XACT_ABORT OFF;

DECLARE @Restriccion sysname = N'CK_ENTREGA_AutorizacionExcepcion';
DECLARE @EntregaObjectId int = OBJECT_ID(N'dbo.ENTREGA', N'U');

IF NOT EXISTS (
    SELECT 1
    FROM sys.check_constraints
    WHERE parent_object_id = @EntregaObjectId
      AND name = @Restriccion
      AND is_disabled = 0
      AND is_not_trusted = 0
)
    THROW 51003, N'No se encontró el CHECK habilitado y validado en dbo.ENTREGA.', 1;

DECLARE @Persona int, @Hackathon int, @Autorizador int, @Reto int,
        @Fase int, @Requisito int, @Equipo int, @Proyecto int;
DECLARE @Fecha date = CONVERT(date, SYSDATETIME());
DECLARE @Fin date = DATEADD(day, 1, @Fecha);
DECLARE @Correo nvarchar(254) = CONCAT(N'tb2-c1-', NEWID(), N'@example.invalid');
DECLARE @Motivo nvarchar(1000) = N'Excepción de prueba';
DECLARE @ErrorEsperado int;
DECLARE @MensajeEsperado nvarchar(4000);

BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO dbo.PERSONA (nombres, apellidos, correo)
    VALUES (N'Prueba', N'TB2 C1', @Correo);
    SET @Persona = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.HACKATHON (
        nombre, descripcion, fechaInicio, fechaFin, fechaInicioInscripcion,
        fechaFinInscripcion, minimoIntegrantesEquipo, maximoIntegrantesEquipo, estado
    )
    VALUES (N'TB2 C1', N'Hackathon de prueba', @Fecha, @Fin, @Fecha, @Fecha, 1, 4, N'ACTIVO');
    SET @Hackathon = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.PARTICIPACION_HACKATHON (idPersona, idHackathon, tipoRol, estado)
    VALUES (@Persona, @Hackathon, N'Organizador', N'ACTIVO');
    SET @Autorizador = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.RETO (idHackathon, nombre, descripcion, estado)
    VALUES (@Hackathon, N'Reto de prueba', N'TB2 C1', N'ACTIVO');
    SET @Reto = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.FASE (idHackathon, nombre, orden, fechaInicio, fechaFin, estado)
    VALUES (@Hackathon, N'Fase de prueba', 1, @Fecha, @Fin, N'ACTIVO');
    SET @Fase = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.REQUISITO_ENTREGA (
        idFase, titulo, descripcion, fechaLimite, obligatorio, permiteActualizacion, estado
    )
    VALUES (@Fase, N'Requisito de prueba', N'TB2 C1', @Fin, 1, 1, N'ACTIVO');
    SET @Requisito = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.EQUIPO (idHackathon, nombre, estado)
    VALUES (@Hackathon, N'Equipo de prueba', N'ACTIVO');
    SET @Equipo = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.PROYECTO (idEquipo, idReto, nombre, descripcion, estado)
    VALUES (@Equipo, @Reto, N'Proyecto de prueba', N'TB2 C1', N'ACTIVO');
    SET @Proyecto = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.ENTREGA (
        idProyecto, idRequisitoEntrega, numeroVersion, estado, motivoExcepcion, idAutorizadoPor
    )
    VALUES
        (@Proyecto, @Requisito, 1, N'REGISTRADA', NULL, NULL),
        (@Proyecto, @Requisito, 2, N'REGISTRADA', NULL, @Autorizador),
        (@Proyecto, @Requisito, 3, N'REGISTRADA', @Motivo, @Autorizador);

    IF @@ROWCOUNT <> 3
        THROW 51004, N'Se esperaban tres inserciones válidas.', 1;

    BEGIN TRY
        INSERT INTO dbo.ENTREGA (
            idProyecto, idRequisitoEntrega, numeroVersion, estado, motivoExcepcion, idAutorizadoPor
        )
        VALUES (@Proyecto, @Requisito, 4, N'REGISTRADA', @Motivo, NULL);
    END TRY
    BEGIN CATCH
        -- 547 también puede proceder de una FK u otro CHECK.
        IF ERROR_NUMBER() <> 547 OR CHARINDEX(@Restriccion, ERROR_MESSAGE()) = 0
            THROW;

        SELECT @ErrorEsperado = ERROR_NUMBER(), @MensajeEsperado = ERROR_MESSAGE();
    END CATCH;

    IF @ErrorEsperado IS NULL
        THROW 51005, N'El CHECK no rechazó el motivo de excepción sin autorizador.', 1;

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    THROW;
END CATCH;

IF @@TRANCOUNT <> 0
   OR EXISTS (SELECT 1 FROM dbo.PERSONA WHERE correo = @Correo)
   OR EXISTS (SELECT 1 FROM dbo.ENTREGA WHERE idProyecto = @Proyecto AND idRequisitoEntrega = @Requisito)
    THROW 51006, N'No se pudo confirmar la reversión de los datos de prueba.', 1;

SELECT s.caso, s.resultado
FROM (VALUES
    (1, N'CHECK habilitado y validado', N'OK'),
    (2, N'Sin motivo y sin autorizador', N'ACEPTADO'),
    (3, N'Con motivo y con autorizador', N'ACEPTADO'),
    (4, N'Con motivo y sin autorizador', N'RECHAZADO POR EL CHECK'),
    (5, N'Sin motivo y con autorizador', N'ACEPTADO')
) AS s (orden, caso, resultado)
ORDER BY s.orden;

SELECT @ErrorEsperado AS error_sql_server, @MensajeEsperado AS mensaje_sql_server;
SELECT @@TRANCOUNT AS transacciones_abiertas, N'ROLLBACK confirmado' AS resultado;
