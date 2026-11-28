-- Pruebas sobre HackaHub. El ROLLBACK puede consumir valores IDENTITY.
SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub'
    THROW 51801, N'Seleccione la base HackaHub.', 1;
IF @@TRANCOUNT <> 0 OR (@@OPTIONS & 2) = 2
    THROW 51802, N'Ejecute sin transacción abierta y con IMPLICIT_TRANSACTIONS OFF.', 1;

SET XACT_ABORT OFF;

DECLARE @Tabla int = OBJECT_ID(N'dbo.PARTICIPACION_HACKATHON', N'U');
DECLARE @Restriccion sysname = N'CK_PARTICIPACION_TipoRol';
DECLARE @Collation sysname;

SELECT @Collation = collation_name FROM sys.columns
WHERE object_id = @Tabla AND name = N'tipoRol'
  AND user_type_id = TYPE_ID(N'nvarchar') AND max_length = 60 AND is_nullable = 0;

IF @Collation IS NULL OR NOT EXISTS (
    SELECT 1 FROM sys.check_constraints
    WHERE parent_object_id = @Tabla AND name = @Restriccion
      AND is_disabled = 0 AND is_not_trusted = 0 AND is_not_for_replication = 0
)
    THROW 51803, N'Falta tipoRol NVARCHAR(30) NOT NULL o el CHECK activo y validado.', 1;

DECLARE @Casos TABLE (
    orden int NOT NULL PRIMARY KEY,
    entrada nvarchar(30) NULL,
    error_esperado int NULL,
    error_observado int NULL,
    mensaje nvarchar(4000) NULL,
    valor_guardado nvarchar(30) NULL
);

-- El error esperado de las variantes se deja abierto para medir la collation.
INSERT INTO @Casos (orden, entrada, error_esperado)
VALUES
    (1, N'Participante', 0), (2, N'Jurado', 0), (3, N'Organizador', 0),
    (4, N'Administrador', 547), (5, NULL, 515),
    (6, N'PARTICIPANTE', NULL), (7, N'participante', NULL),
    (8, N'JURADO', NULL), (9, N'jurado', NULL),
    (10, N'ORGANIZADOR', NULL), (11, N'organizador', NULL);

DECLARE @Fecha date = CONVERT(date, SYSDATETIME());
DECLARE @Fin date = DATEADD(day, 1, @Fecha);
DECLARE @Prefijo nvarchar(60) = CONCAT(N'tb2-c4-', CONVERT(nvarchar(36), NEWID()), N'-');
DECLARE @Hackathon int, @Persona int, @Participacion int;
DECLARE @Orden int = 1;
DECLARE @Rol nvarchar(30), @Guardado nvarchar(30);
DECLARE @Esperado int, @Observado int;
DECLARE @Mensaje nvarchar(4000);

BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO dbo.HACKATHON (
        nombre, descripcion, fechaInicio, fechaFin, fechaInicioInscripcion,
        fechaFinInscripcion, minimoIntegrantesEquipo, maximoIntegrantesEquipo, estado
    )
    VALUES (N'TB2 C4', N'Hackathon de prueba', @Fecha, @Fin, @Fecha, @Fecha, 1, 4, N'ACTIVO');
    SET @Hackathon = CONVERT(int, SCOPE_IDENTITY());

    WHILE @Orden <= (SELECT COUNT(*) FROM @Casos)
    BEGIN
        SELECT @Rol = entrada, @Esperado = error_esperado FROM @Casos WHERE orden = @Orden;
        SELECT @Guardado = NULL, @Observado = 0, @Mensaje = NULL;

        -- Una persona por caso mantiene válido el UNIQUE (idPersona, idHackathon).
        INSERT INTO dbo.PERSONA (nombres, apellidos, correo)
        VALUES (N'Prueba', N'TB2 C4', CONCAT(@Prefijo, @Orden, N'@example.invalid'));
        SET @Persona = CONVERT(int, SCOPE_IDENTITY());

        BEGIN TRY
            INSERT INTO dbo.PARTICIPACION_HACKATHON (idPersona, idHackathon, tipoRol, estado)
            VALUES (@Persona, @Hackathon, @Rol, N'ACTIVO');
            SET @Participacion = CONVERT(int, SCOPE_IDENTITY());
        END TRY
        BEGIN CATCH
            IF NOT (
                (ERROR_NUMBER() = 547 AND CHARINDEX(@Restriccion, ERROR_MESSAGE()) > 0)
                OR (ERROR_NUMBER() = 515 AND CHARINDEX(N'tipoRol', ERROR_MESSAGE()) > 0)
            )
                THROW;
            SELECT @Observado = ERROR_NUMBER(), @Mensaje = ERROR_MESSAGE();
        END CATCH;

        IF (@Esperado IS NOT NULL AND @Esperado <> @Observado)
           OR (@Esperado IS NULL AND @Observado NOT IN (0, 547))
            THROW 51804, N'El resultado del caso no coincide con la regla probada.', 1;

        IF @Observado = 0
        BEGIN
            SELECT @Guardado = tipoRol FROM dbo.PARTICIPACION_HACKATHON
            WHERE idParticipacion = @Participacion AND idPersona = @Persona AND idHackathon = @Hackathon;
            IF @Guardado IS NULL
                THROW 51805, N'No se encontró la fila que debía haberse insertado.', 1;
        END;

        UPDATE @Casos SET error_observado = @Observado, mensaje = @Mensaje, valor_guardado = @Guardado
        WHERE orden = @Orden;
        SET @Orden += 1;
    END;

    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;

IF @@TRANCOUNT <> 0
   OR EXISTS (SELECT 1 FROM dbo.HACKATHON WHERE idHackathon = @Hackathon)
   OR EXISTS (SELECT 1 FROM dbo.PERSONA WHERE correo LIKE @Prefijo + N'%')
   OR EXISTS (SELECT 1 FROM dbo.PARTICIPACION_HACKATHON WHERE idHackathon = @Hackathon)
    THROW 51806, N'No se pudo confirmar la reversión de las filas sintéticas.', 1;

SELECT @Collation AS collation_tipoRol;
SELECT name, is_disabled, is_not_trusted, definition
FROM sys.check_constraints WHERE parent_object_id = @Tabla AND name = @Restriccion;

SELECT orden, entrada, CASE error_observado WHEN 0 THEN N'ACEPTADO' ELSE N'RECHAZADO' END AS resultado,
       NULLIF(error_observado, 0) AS error_sql_server, valor_guardado, mensaje
FROM @Casos ORDER BY orden;

SELECT @@TRANCOUNT AS transacciones_abiertas, N'ROLLBACK confirmado' AS resultado;
