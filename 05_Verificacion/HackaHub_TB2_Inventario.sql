SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub'
    THROW 51201, N'Seleccione la base HackaHub antes de consultar el catálogo.', 1;

SELECT @@SERVERNAME AS servidor, SERVERPROPERTY('ProductVersion') AS version,
       DB_NAME() AS base, ORIGINAL_LOGIN() AS login_original;

SELECT
    (SELECT COUNT(*) FROM sys.tables WHERE is_ms_shipped = 0) AS tablas,
    COUNT(*) AS restricciones,
    COUNT(CASE WHEN type = 'C' THEN 1 END) AS [CHECK],
    COUNT(CASE WHEN type = 'D' THEN 1 END) AS [DEFAULT],
    COUNT(CASE WHEN type = 'F' THEN 1 END) AS [FOREIGN KEY],
    COUNT(CASE WHEN type = 'PK' THEN 1 END) AS [PRIMARY KEY],
    COUNT(CASE WHEN type = 'UQ' THEN 1 END) AS [UNIQUE],
    COUNT(CASE WHEN type = 'EC' THEN 1 END) AS [EDGE]
FROM sys.objects
WHERE is_ms_shipped = 0 AND type IN ('C', 'D', 'F', 'PK', 'UQ', 'EC');

SELECT SCHEMA_NAME(schema_id) AS esquema, name AS tabla, object_id
FROM sys.tables
WHERE is_ms_shipped = 0
ORDER BY esquema, tabla;

SELECT OBJECT_SCHEMA_NAME(parent_object_id) AS esquema,
       OBJECT_NAME(parent_object_id) AS tabla, name AS restriccion, type, object_id
FROM sys.objects
WHERE is_ms_shipped = 0 AND type IN ('C', 'D', 'F', 'PK', 'UQ', 'EC')
ORDER BY esquema, tabla, restriccion;

SELECT name, is_disabled, is_not_trusted, definition
FROM sys.check_constraints
WHERE parent_object_id = OBJECT_ID(N'dbo.ENTREGA', N'U')
  AND name = N'CK_ENTREGA_AutorizacionExcepcion';
