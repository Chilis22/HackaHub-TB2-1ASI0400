-- Ejecutar conectado a HackaHub.
SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub'
    THROW 51301, N'Seleccione la base HackaHub antes de ejecutar la migración.', 1;

IF @@TRANCOUNT <> 0 OR (@@OPTIONS & 2) = 2
    THROW 51302, N'Ejecute sin transacción abierta y con IMPLICIT_TRANSACTIONS OFF.', 1;

SET XACT_ABORT ON;

DECLARE @Fase int = OBJECT_ID(N'dbo.FASE', N'U');
DECLARE @Requisito int = OBJECT_ID(N'dbo.REQUISITO_ENTREGA', N'U');
DECLARE @NombreFase sysname = N'UQ_FASE_HackathonOrden';
DECLARE @NombreRequisito sysname = N'UQ_REQUISITO_ENTREGA_FaseTitulo';
DECLARE @Duplicados bigint;
DECLARE @Resultado nvarchar(60) = N'Restricción agregada';
DECLARE @Indices TABLE (
    tabla_id int NOT NULL,
    nombre sysname NOT NULL,
    restriccion sysname NULL,
    deshabilitado bit NOT NULL,
    filtrado bit NOT NULL,
    omite_duplicados bit NOT NULL,
    columnas_clave int NOT NULL,
    primera sysname NULL,
    segunda sysname NULL
);

IF @Fase IS NULL OR @Requisito IS NULL
    THROW 51303, N'Se requieren las tablas dbo.FASE y dbo.REQUISITO_ENTREGA.', 1;

IF COL_LENGTH(N'dbo.FASE', N'idHackathon') IS NULL
   OR COL_LENGTH(N'dbo.FASE', N'orden') IS NULL
   OR COL_LENGTH(N'dbo.REQUISITO_ENTREGA', N'idFase') IS NULL
   OR COL_LENGTH(N'dbo.REQUISITO_ENTREGA', N'titulo') IS NULL
    THROW 51304, N'Faltan columnas para verificar o aplicar los UNIQUE compuestos.', 1;

SELECT @@SERVERNAME AS servidor, SERVERPROPERTY('ProductVersion') AS version,
       DB_NAME() AS base, ORIGINAL_LOGIN() AS login_original;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Impedir cambios en REQUISITO_ENTREGA entre la comprobación y el ALTER.
    EXEC sys.sp_executesql N'
        SELECT @Total = COUNT_BIG(*)
        FROM (
            SELECT idFase, titulo
            FROM dbo.REQUISITO_ENTREGA WITH (TABLOCKX, HOLDLOCK)
            GROUP BY idFase, titulo
            HAVING COUNT_BIG(*) > 1
        ) AS duplicados;',
        N'@Total bigint OUTPUT', @Total = @Duplicados OUTPUT;

    SELECT @Duplicados AS combinaciones_duplicadas;

    IF @Duplicados > 0
        THROW 51305, N'Existen combinaciones duplicadas de fase y título.', 1;

    INSERT INTO @Indices
    SELECT i.object_id, i.name, uq.name, i.is_disabled, i.has_filter, i.ignore_dup_key,
           clave.total, clave.primera, clave.segunda
    FROM sys.indexes AS i
    LEFT JOIN sys.key_constraints AS uq
        ON uq.parent_object_id = i.object_id AND uq.unique_index_id = i.index_id AND uq.type = 'UQ'
    CROSS APPLY (
        SELECT COUNT(*) AS total,
               MAX(CASE WHEN ic.key_ordinal = 1 THEN c.name ELSE N'' END) AS primera,
               MAX(CASE WHEN ic.key_ordinal = 2 THEN c.name ELSE N'' END) AS segunda
        FROM sys.index_columns AS ic
        JOIN sys.columns AS c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
        WHERE ic.object_id = i.object_id AND ic.index_id = i.index_id AND ic.key_ordinal > 0
    ) AS clave
    WHERE i.object_id IN (@Fase, @Requisito) AND i.is_unique = 1 AND i.is_hypothetical = 0;

    IF NOT EXISTS (
        SELECT 1 FROM @Indices
        WHERE tabla_id = @Fase AND restriccion = @NombreFase
          AND deshabilitado = 0 AND filtrado = 0 AND omite_duplicados = 0
          AND columnas_clave = 2 AND primera = N'idHackathon' AND segunda = N'orden'
    )
        THROW 51306, N'El UNIQUE existente de FASE no coincide con el nombre, estado o clave aprobados.', 1;

    SELECT nombre, restriccion, deshabilitado, filtrado, omite_duplicados, primera, segunda
    FROM @Indices
    WHERE tabla_id = @Requisito AND columnas_clave = 2
      AND primera IN (N'idFase', N'titulo') AND segunda IN (N'idFase', N'titulo');

    IF EXISTS (
        SELECT 1 FROM @Indices
        WHERE tabla_id = @Requisito AND columnas_clave = 2
          AND primera IN (N'idFase', N'titulo') AND segunda IN (N'idFase', N'titulo')
          AND (restriccion IS NULL OR restriccion <> @NombreRequisito)
    )
        THROW 51307, N'Existe otra restricción o índice único para el par fase y título. Revise su definición.', 1;

    IF EXISTS (SELECT 1 FROM sys.objects WHERE schema_id = SCHEMA_ID(N'dbo') AND name = @NombreRequisito)
       OR EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = @Requisito AND name = @NombreRequisito)
    BEGIN
        IF NOT EXISTS (
            SELECT 1 FROM @Indices
            WHERE tabla_id = @Requisito AND restriccion = @NombreRequisito
              AND deshabilitado = 0 AND filtrado = 0 AND omite_duplicados = 0
              AND columnas_clave = 2 AND primera = N'idFase' AND segunda = N'titulo'
        )
            THROW 51308, N'El nombre del UNIQUE está ocupado por un objeto con otra definición o estado.', 1;

        SET @Resultado = N'Restricción existente y habilitada';
    END
    ELSE
    BEGIN
        ALTER TABLE dbo.REQUISITO_ENTREGA
            ADD CONSTRAINT UQ_REQUISITO_ENTREGA_FaseTitulo UNIQUE (idFase, titulo);
    END;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;

SELECT @NombreFase AS restriccion_fase, N'Existente y habilitada' AS estado;
SELECT @NombreRequisito AS restriccion_requisito, @Resultado AS resultado;
