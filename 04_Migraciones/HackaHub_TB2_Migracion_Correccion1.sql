-- Ejecutar conectado a HackaHub.
SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub'
    THROW 51101, N'Seleccione la base HackaHub antes de ejecutar la migración.', 1;

IF @@TRANCOUNT <> 0 OR (@@OPTIONS & 2) = 2
    THROW 51102, N'Ejecute sin transacción abierta y con IMPLICIT_TRANSACTIONS OFF.', 1;

SET XACT_ABORT ON;

DECLARE @Entrega int = OBJECT_ID(N'dbo.ENTREGA', N'U');
DECLARE @Nombre sysname = N'CK_ENTREGA_AutorizacionExcepcion';
DECLARE @Incompatibles bigint;
DECLARE @Resultado nvarchar(60) = N'Agregada con WITH CHECK';

IF @Entrega IS NULL
    THROW 51103, N'No existe dbo.ENTREGA en HackaHub.', 1;

IF COL_LENGTH(N'dbo.ENTREGA', N'motivoExcepcion') IS NULL
   OR COL_LENGTH(N'dbo.ENTREGA', N'idAutorizadoPor') IS NULL
    THROW 51104, N'Faltan columnas requeridas en dbo.ENTREGA.', 1;

SELECT @@SERVERNAME AS servidor, SERVERPROPERTY('ProductVersion') AS version,
       DB_NAME() AS base, ORIGINAL_LOGIN() AS login_original;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Mantener el resultado de la comprobación hasta confirmar el ALTER.
    EXEC sys.sp_executesql N'
        SELECT @Total = COUNT_BIG(*)
        FROM dbo.ENTREGA WITH (TABLOCKX, HOLDLOCK)
        WHERE motivoExcepcion IS NOT NULL AND idAutorizadoPor IS NULL;',
        N'@Total bigint OUTPUT', @Total = @Incompatibles OUTPUT;

    SELECT @Incompatibles AS registros_incompatibles;

    IF @Incompatibles > 0
        THROW 51105, N'Hay entregas con motivo de excepción y sin autorizador.', 1;

    IF EXISTS (SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND name = @Nombre)
    BEGIN
        IF NOT EXISTS (
            SELECT 1
            FROM sys.check_constraints
            WHERE parent_object_id = @Entrega
              AND name = @Nombre
              AND is_disabled = 0
              AND is_not_trusted = 0
              AND definition = N'([motivoExcepcion] IS NULL OR [idAutorizadoPor] IS NOT NULL)'
        )
            THROW 51106, N'El nombre del CHECK está ocupado y la definición o el estado no coincide.', 1;

        SET @Resultado = N'Ya aplicada y validada';
    END
    ELSE
    BEGIN
        ALTER TABLE dbo.ENTREGA WITH CHECK
            ADD CONSTRAINT CK_ENTREGA_AutorizacionExcepcion
                CHECK (motivoExcepcion IS NULL OR idAutorizadoPor IS NOT NULL);
    END;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;

SELECT @Resultado AS resultado;
SELECT name, is_disabled, is_not_trusted, definition
FROM sys.check_constraints
WHERE parent_object_id = @Entrega AND name = @Nombre;
