-- Ejecutar conectado a HackaHub. ROLLBACK revierte las filas, pero puede consumir IDENTITY.
SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub'
    THROW 51401, N'Seleccione la base HackaHub antes de ejecutar las pruebas.', 1;

IF @@TRANCOUNT <> 0 OR (@@OPTIONS & 2) = 2
    THROW 51402, N'Ejecute sin transacción abierta y con IMPLICIT_TRANSACTIONS OFF.', 1;

SET XACT_ABORT OFF;

DECLARE @ResultadosCatalogo TABLE (
    restriccion sysname NOT NULL,
    is_disabled bit NOT NULL,
    primera sysname NOT NULL,
    segunda sysname NOT NULL
);

INSERT INTO @ResultadosCatalogo
SELECT uq.name, i.is_disabled,
       MAX(CASE WHEN ic.key_ordinal = 1 THEN c.name ELSE N'' END),
       MAX(CASE WHEN ic.key_ordinal = 2 THEN c.name ELSE N'' END)
FROM sys.key_constraints AS uq
JOIN sys.indexes AS i ON i.object_id = uq.parent_object_id AND i.index_id = uq.unique_index_id
JOIN sys.index_columns AS ic ON ic.object_id = i.object_id AND ic.index_id = i.index_id
JOIN sys.columns AS c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
WHERE uq.type = 'UQ' AND i.is_unique = 1 AND i.is_disabled = 0
  AND i.has_filter = 0 AND i.ignore_dup_key = 0 AND ic.key_ordinal > 0
  AND (
      (uq.parent_object_id = OBJECT_ID(N'dbo.FASE', N'U') AND uq.name = N'UQ_FASE_HackathonOrden')
      OR
      (uq.parent_object_id = OBJECT_ID(N'dbo.REQUISITO_ENTREGA', N'U') AND uq.name = N'UQ_REQUISITO_ENTREGA_FaseTitulo')
  )
GROUP BY uq.name, i.is_disabled
HAVING COUNT(*) = 2;

IF NOT EXISTS (
    SELECT 1 FROM @ResultadosCatalogo WHERE restriccion = N'UQ_FASE_HackathonOrden'
      AND primera = N'idHackathon' AND segunda = N'orden'
)
OR NOT EXISTS (
    SELECT 1 FROM @ResultadosCatalogo WHERE restriccion = N'UQ_REQUISITO_ENTREGA_FaseTitulo'
      AND primera = N'idFase' AND segunda = N'titulo'
)
    THROW 51403, N'Falta un UNIQUE habilitado con las columnas y el orden aprobados.', 1;

DECLARE @Hackathon int, @Fase1 int, @Fase2 int;
DECLARE @Fecha date = CONVERT(date, SYSDATETIME());
DECLARE @Fin date = DATEADD(day, 1, @Fecha);
DECLARE @Nombre nvarchar(180) = CONCAT(N'TB2 C2 ', NEWID());
DECLARE @Titulo nvarchar(180) = N'Requisito de prueba';
DECLARE @OtroTitulo nvarchar(180) = N'Otro requisito de prueba';
DECLARE @ErrorRequisito int, @ErrorFase int;
DECLARE @MensajeRequisito nvarchar(4000), @MensajeFase nvarchar(4000);

BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO dbo.HACKATHON (
        nombre, descripcion, fechaInicio, fechaFin, fechaInicioInscripcion,
        fechaFinInscripcion, minimoIntegrantesEquipo, maximoIntegrantesEquipo, estado
    )
    VALUES (@Nombre, N'Hackathon de prueba', @Fecha, @Fin, @Fecha, @Fecha, 1, 4, N'ACTIVO');
    SET @Hackathon = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.FASE (idHackathon, nombre, orden, fechaInicio, fechaFin, estado)
    VALUES (@Hackathon, N'Fase 1 de prueba', 1, @Fecha, @Fin, N'ACTIVO');
    SET @Fase1 = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.FASE (idHackathon, nombre, orden, fechaInicio, fechaFin, estado)
    VALUES (@Hackathon, N'Fase 2 de prueba', 2, @Fecha, @Fin, N'ACTIVO');
    SET @Fase2 = CONVERT(int, SCOPE_IDENTITY());

    -- Requisito base, mismo título en otra fase y título distinto en la fase base.
    INSERT INTO dbo.REQUISITO_ENTREGA (
        idFase, titulo, descripcion, fechaLimite, obligatorio, permiteActualizacion, estado
    )
    VALUES
        (@Fase1, @Titulo, N'TB2 C2', @Fin, 1, 1, N'ACTIVO'),
        (@Fase2, @Titulo, N'TB2 C2', @Fin, 1, 1, N'ACTIVO'),
        (@Fase1, @OtroTitulo, N'TB2 C2', @Fin, 1, 1, N'ACTIVO');

    IF @@ROWCOUNT <> 3
        THROW 51404, N'Se esperaban tres inserciones válidas de requisitos.', 1;

    BEGIN TRY
        INSERT INTO dbo.REQUISITO_ENTREGA (
            idFase, titulo, descripcion, fechaLimite, obligatorio, permiteActualizacion, estado
        )
        VALUES (@Fase1, @Titulo, N'Requisito duplicado', @Fin, 1, 1, N'ACTIVO');
    END TRY
    BEGIN CATCH
        IF ERROR_NUMBER() <> 2627 OR CHARINDEX(N'UQ_REQUISITO_ENTREGA_FaseTitulo', ERROR_MESSAGE()) = 0
            THROW;
        SELECT @ErrorRequisito = ERROR_NUMBER(), @MensajeRequisito = ERROR_MESSAGE();
    END CATCH;

    IF @ErrorRequisito IS NULL
        THROW 51405, N'Se aceptó un título repetido en la misma fase.', 1;

    BEGIN TRY
        INSERT INTO dbo.FASE (idHackathon, nombre, orden, fechaInicio, fechaFin, estado)
        VALUES (@Hackathon, N'Fase con orden duplicado', 1, @Fecha, @Fin, N'ACTIVO');
    END TRY
    BEGIN CATCH
        IF ERROR_NUMBER() <> 2627 OR CHARINDEX(N'UQ_FASE_HackathonOrden', ERROR_MESSAGE()) = 0
            THROW;
        SELECT @ErrorFase = ERROR_NUMBER(), @MensajeFase = ERROR_MESSAGE();
    END CATCH;

    IF @ErrorFase IS NULL
        THROW 51406, N'Se aceptó un orden repetido en la misma hackathon.', 1;

    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;

IF @@TRANCOUNT <> 0
   OR EXISTS (SELECT 1 FROM dbo.HACKATHON WHERE idHackathon = @Hackathon)
   OR EXISTS (SELECT 1 FROM dbo.FASE WHERE idHackathon = @Hackathon)
   OR EXISTS (SELECT 1 FROM dbo.REQUISITO_ENTREGA WHERE idFase IN (@Fase1, @Fase2))
    THROW 51407, N'No se pudo confirmar la reversión de las filas de prueba.', 1;

SELECT restriccion, is_disabled, primera, segunda FROM @ResultadosCatalogo ORDER BY restriccion;

SELECT casos.caso, casos.resultado, casos.error_sql_server
FROM (VALUES
    (1, N'Mismo título en la misma fase', N'RECHAZADO', @ErrorRequisito),
    (2, N'Mismo título en fases distintas', N'ACEPTADO', NULL),
    (3, N'Títulos distintos en la misma fase', N'ACEPTADO', NULL),
    (4, N'Mismo orden en la misma hackathon', N'RECHAZADO', @ErrorFase)
) AS casos (orden, caso, resultado, error_sql_server)
ORDER BY casos.orden;

SELECT @MensajeRequisito AS mensaje_duplicado_requisito, @MensajeFase AS mensaje_duplicado_fase;
SELECT @@TRANCOUNT AS transacciones_abiertas, N'ROLLBACK confirmado' AS resultado;
