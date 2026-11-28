-- Ejecutar conectado a HackaHub.
SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub'
    THROW 51701, N'Seleccione la base HackaHub.', 1;
IF @@TRANCOUNT <> 0 OR (@@OPTIONS & 2) = 2
    THROW 51702, N'Ejecute sin transacción abierta y con IMPLICIT_TRANSACTIONS OFF.', 1;

SET XACT_ABORT ON;

DECLARE @Tabla int = OBJECT_ID(N'dbo.PARTICIPACION_HACKATHON', N'U');
DECLARE @Nombre sysname = N'CK_PARTICIPACION_TipoRol';
DECLARE @Incompatibles bigint;
DECLARE @Resultado nvarchar(60) = N'Restricción agregada con WITH CHECK';

IF @Tabla IS NULL
    THROW 51703, N'No existe dbo.PARTICIPACION_HACKATHON.', 1;
IF NOT EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = @Tabla AND name = N'tipoRol'
      AND user_type_id = TYPE_ID(N'nvarchar') AND max_length = 60 AND is_nullable = 0
      AND is_computed = 0
)
    THROW 51704, N'tipoRol debe ser NVARCHAR(30) NOT NULL.', 1;

SELECT @@SERVERNAME AS servidor, SERVERPROPERTY('ProductVersion') AS version,
       DB_NAME() AS base, ORIGINAL_LOGIN() AS login_original;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Mantener estable el recuento de incompatibles hasta confirmar el ALTER.
    EXEC sys.sp_executesql N'
        SELECT @Total = COUNT_BIG(*)
        FROM dbo.PARTICIPACION_HACKATHON WITH (TABLOCKX, HOLDLOCK)
        WHERE tipoRol IS NULL OR tipoRol NOT IN (N''Participante'', N''Jurado'', N''Organizador'');',
        N'@Total bigint OUTPUT', @Total = @Incompatibles OUTPUT;

    SELECT @Incompatibles AS roles_incompatibles;
    IF @Incompatibles > 0
        THROW 51705, N'Existen roles incompatibles. Revise los registros antes de continuar.', 1;

    IF EXISTS (SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND name = @Nombre)
    BEGIN
        SET @Resultado = N'Restricción existente, habilitada y validada';
    END
    ELSE
    BEGIN
        ALTER TABLE dbo.PARTICIPACION_HACKATHON WITH CHECK
            ADD CONSTRAINT CK_PARTICIPACION_TipoRol
            CHECK (tipoRol IN (N'Participante', N'Jurado', N'Organizador'));
    END;

    DECLARE @Definicion nvarchar(max);
    SELECT @Definicion = definition
    FROM sys.check_constraints
    WHERE parent_object_id = @Tabla AND name = @Nombre
      AND is_disabled = 0 AND is_not_trusted = 0 AND is_not_for_replication = 0;

    -- SQL Server guarda IN como una disyunción de igualdades.
    IF @Definicion IS NULL OR @Definicion COLLATE Latin1_General_100_BIN2 <>
        N'([tipoRol]=N''Organizador'' OR [tipoRol]=N''Jurado'' OR [tipoRol]=N''Participante'')'
        THROW 51706, N'El CHECK no coincide con el nombre, la definición o el estado aprobados.', 1;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;

SELECT @Resultado AS resultado, @@TRANCOUNT AS transacciones_abiertas;
SELECT name, is_disabled, is_not_trusted, definition
FROM sys.check_constraints WHERE parent_object_id = @Tabla AND name = @Nombre;
