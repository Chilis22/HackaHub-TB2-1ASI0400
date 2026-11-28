-- Verificación de la corrección 3. El ROLLBACK puede consumir valores IDENTITY.
SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub'
    THROW 51601, N'Seleccione HackaHub antes de probar.', 1;
IF @@TRANCOUNT <> 0 OR (@@OPTIONS & 2) = 2
    THROW 51602, N'Ejecute sin transacción abierta y con IMPLICIT_TRANSACTIONS OFF.', 1;

SET XACT_ABORT OFF;

DECLARE @AsignacionTabla int = OBJECT_ID(N'dbo.ASIGNACION_JURADO', N'U');
DECLARE @EvaluacionTabla int = OBJECT_ID(N'dbo.EVALUACION', N'U');
DECLARE @FkEsperadas TABLE (tabla_id int NOT NULL, nombre sysname NOT NULL);
INSERT INTO @FkEsperadas VALUES
    (@AsignacionTabla, N'FK_ASIGNACION_JURADO_RubricaFase'),
    (@AsignacionTabla, N'FK_FASE_TO_ASIGNACION_JURADO'),
    (@EvaluacionTabla, N'FK_ASIGNACION_JURADO_TO_EVALUACION');

IF EXISTS (
    SELECT 1 FROM @FkEsperadas AS esperada
    WHERE NOT EXISTS (
        SELECT 1 FROM sys.foreign_keys AS fk
        WHERE fk.parent_object_id = esperada.tabla_id AND fk.name = esperada.nombre
          AND fk.is_disabled = 0 AND fk.is_not_trusted = 0
    )
)
OR COL_LENGTH(N'dbo.EVALUACION', N'idRubrica') IS NOT NULL
OR OBJECT_ID(N'dbo.FK_RUBRICA_TO_EVALUACION', N'F') IS NOT NULL
OR NOT EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = @AsignacionTabla AND name = N'idRubrica'
      AND user_type_id = TYPE_ID(N'int') AND is_nullable = 0
)
    THROW 51603, N'Las claves foráneas o las columnas de la corrección 3 no coinciden.', 1;

DECLARE @UniqueEsperadas TABLE (tabla_id int NOT NULL, nombre sysname NOT NULL);
INSERT INTO @UniqueEsperadas VALUES
    (OBJECT_ID(N'dbo.RUBRICA', N'U'), N'UQ_RUBRICA_RubricaFase'),
    (@AsignacionTabla, N'UQ_ASIGNACION_JURADO_Contexto'),
    (@EvaluacionTabla, N'UQ_EVALUACION_idAsignacionJurado'),
    (OBJECT_ID(N'dbo.FASE', N'U'), N'UQ_FASE_HackathonOrden'),
    (OBJECT_ID(N'dbo.REQUISITO_ENTREGA', N'U'), N'UQ_REQUISITO_ENTREGA_FaseTitulo');

IF EXISTS (
    SELECT 1 FROM @UniqueEsperadas AS esperada
    WHERE NOT EXISTS (
        SELECT 1 FROM sys.key_constraints AS uq
        JOIN sys.indexes AS i ON i.object_id = uq.parent_object_id AND i.index_id = uq.unique_index_id
        WHERE uq.parent_object_id = esperada.tabla_id AND uq.name = esperada.nombre AND uq.type = 'UQ'
          AND i.is_disabled = 0 AND i.ignore_dup_key = 0
    )
)
OR NOT EXISTS (
    SELECT 1 FROM sys.check_constraints
    WHERE parent_object_id = OBJECT_ID(N'dbo.ENTREGA', N'U')
      AND name = N'CK_ENTREGA_AutorizacionExcepcion'
      AND is_disabled = 0 AND is_not_trusted = 0
      AND definition = N'([motivoExcepcion] IS NULL OR [idAutorizadoPor] IS NOT NULL)'
)
    THROW 51604, N'Faltan restricciones vigentes de la corrección 3 o de correcciones anteriores.', 1;

DECLARE @Fecha date = CONVERT(date, SYSDATETIME());
DECLARE @Fin date = DATEADD(day, 1, @Fecha);
DECLARE @Persona int, @Hackathon int, @Jurado int, @Reto int, @Equipo int, @Proyecto int;
DECLARE @Fase1 int, @Fase2 int, @Rubrica1 int, @Rubrica2 int, @Asignacion int, @Evaluacion int;
DECLARE @Correo nvarchar(254) = CONCAT(N'tb2-c3-', NEWID(), N'@example.invalid');
DECLARE @AsignacionInexistente int = -1;
DECLARE @ErrorFase nvarchar(4000), @ErrorAsignacion nvarchar(4000), @ErrorContexto nvarchar(4000);

BEGIN TRY
    BEGIN TRANSACTION;

    IF EXISTS (SELECT 1 FROM dbo.ASIGNACION_JURADO WITH (UPDLOCK, HOLDLOCK)
               WHERE idAsignacionJurado = @AsignacionInexistente)
        THROW 51605, N'El ID elegido para la prueba de FK de evaluación ya está ocupado.', 1;

    INSERT INTO dbo.PERSONA (nombres, apellidos, correo) VALUES (N'Prueba', N'TB2 C3', @Correo);
    SET @Persona = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.HACKATHON (
        nombre, descripcion, fechaInicio, fechaFin, fechaInicioInscripcion,
        fechaFinInscripcion, minimoIntegrantesEquipo, maximoIntegrantesEquipo, estado
    )
    VALUES (N'TB2 C3', N'Hackathon de prueba', @Fecha, @Fin, @Fecha, @Fecha, 1, 4, N'ACTIVO');
    SET @Hackathon = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.PARTICIPACION_HACKATHON (idPersona, idHackathon, tipoRol, estado)
    VALUES (@Persona, @Hackathon, N'Jurado', N'ACTIVO');
    SET @Jurado = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.RETO (idHackathon, nombre, descripcion, estado)
    VALUES (@Hackathon, N'Reto de prueba', N'TB2 C3', N'ACTIVO');
    SET @Reto = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.EQUIPO (idHackathon, nombre, estado)
    VALUES (@Hackathon, N'Equipo de prueba', N'ACTIVO');
    SET @Equipo = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.PROYECTO (idEquipo, idReto, nombre, descripcion, estado)
    VALUES (@Equipo, @Reto, N'Proyecto de prueba', N'TB2 C3', N'ACTIVO');
    SET @Proyecto = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.FASE (idHackathon, nombre, orden, fechaInicio, fechaFin, estado)
    VALUES (@Hackathon, N'Fase 1 de prueba', 1, @Fecha, @Fin, N'ACTIVO');
    SET @Fase1 = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.FASE (idHackathon, nombre, orden, fechaInicio, fechaFin, estado)
    VALUES (@Hackathon, N'Fase 2 de prueba', 2, @Fecha, @Fin, N'ACTIVO');
    SET @Fase2 = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.RUBRICA (idFase, idReto, nombre, estado)
    VALUES (@Fase1, @Reto, N'Rúbrica 1 de prueba', N'ACTIVO');
    SET @Rubrica1 = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.RUBRICA (idFase, idReto, nombre, estado)
    VALUES (@Fase2, @Reto, N'Rúbrica 2 de prueba', N'ACTIVO');
    SET @Rubrica2 = CONVERT(int, SCOPE_IDENTITY());

    INSERT INTO dbo.ASIGNACION_JURADO (idParticipacionJurado, idProyecto, idFase, idRubrica)
    VALUES (@Jurado, @Proyecto, @Fase1, @Rubrica1);
    SET @Asignacion = CONVERT(int, SCOPE_IDENTITY());

    BEGIN TRY
        INSERT INTO dbo.ASIGNACION_JURADO (idParticipacionJurado, idProyecto, idFase, idRubrica)
        VALUES (@Jurado, @Proyecto, @Fase2, @Rubrica1);
    END TRY
    BEGIN CATCH
        IF ERROR_NUMBER() <> 547 OR CHARINDEX(N'FK_ASIGNACION_JURADO_RubricaFase', ERROR_MESSAGE()) = 0
            THROW;
        SET @ErrorFase = ERROR_MESSAGE();
    END CATCH;
    IF @ErrorFase IS NULL
        THROW 51606, N'Se aceptó una rúbrica de otra fase.', 1;

    INSERT INTO dbo.EVALUACION (idAsignacionJurado, fechaInicio, estado)
    VALUES (@Asignacion, @Fecha, N'EN_PROCESO');
    SET @Evaluacion = CONVERT(int, SCOPE_IDENTITY());

    IF NOT EXISTS (
        SELECT 1 FROM dbo.EVALUACION AS e
        JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = e.idAsignacionJurado
        JOIN dbo.RUBRICA AS r ON r.idRubrica = a.idRubrica AND r.idFase = a.idFase
        WHERE e.idEvaluacion = @Evaluacion AND a.idAsignacionJurado = @Asignacion AND r.idRubrica = @Rubrica1
    )
        THROW 51607, N'La evaluación no resolvió la rúbrica desde su asignación.', 1;

    BEGIN TRY
        INSERT INTO dbo.EVALUACION (idAsignacionJurado, estado) VALUES (@AsignacionInexistente, N'EN_PROCESO');
    END TRY
    BEGIN CATCH
        IF ERROR_NUMBER() <> 547 OR CHARINDEX(N'FK_ASIGNACION_JURADO_TO_EVALUACION', ERROR_MESSAGE()) = 0
            THROW;
        SET @ErrorAsignacion = ERROR_MESSAGE();
    END CATCH;
    IF @ErrorAsignacion IS NULL
        THROW 51608, N'Se aceptó una evaluación para una asignación inexistente.', 1;

    BEGIN TRY
        INSERT INTO dbo.ASIGNACION_JURADO (idParticipacionJurado, idProyecto, idFase, idRubrica)
        VALUES (@Jurado, @Proyecto, @Fase1, @Rubrica1);
    END TRY
    BEGIN CATCH
        IF ERROR_NUMBER() <> 2627 OR CHARINDEX(N'UQ_ASIGNACION_JURADO_Contexto', ERROR_MESSAGE()) = 0
            THROW;
        SET @ErrorContexto = ERROR_MESSAGE();
    END CATCH;
    IF @ErrorContexto IS NULL
        THROW 51609, N'Se aceptó un contexto duplicado de asignación.', 1;

    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;

IF @@TRANCOUNT <> 0
   OR EXISTS (SELECT 1 FROM dbo.PERSONA WHERE correo = @Correo)
   OR EXISTS (SELECT 1 FROM dbo.HACKATHON WHERE idHackathon = @Hackathon)
   OR EXISTS (SELECT 1 FROM dbo.PARTICIPACION_HACKATHON WHERE idParticipacion = @Jurado)
   OR EXISTS (SELECT 1 FROM dbo.RETO WHERE idReto = @Reto)
   OR EXISTS (SELECT 1 FROM dbo.EQUIPO WHERE idEquipo = @Equipo)
   OR EXISTS (SELECT 1 FROM dbo.PROYECTO WHERE idProyecto = @Proyecto)
   OR EXISTS (SELECT 1 FROM dbo.FASE WHERE idFase IN (@Fase1, @Fase2))
   OR EXISTS (SELECT 1 FROM dbo.RUBRICA WHERE idRubrica IN (@Rubrica1, @Rubrica2))
   OR EXISTS (SELECT 1 FROM dbo.ASIGNACION_JURADO WHERE idAsignacionJurado = @Asignacion)
   OR EXISTS (SELECT 1 FROM dbo.EVALUACION WHERE idEvaluacion = @Evaluacion)
    THROW 51610, N'No se pudo confirmar la reversión de las filas sintéticas.', 1;

SELECT escenarios.caso, escenarios.resultado, escenarios.detalle
FROM (VALUES
    (1, N'Rúbrica de la misma fase', N'ACEPTADO', NULL),
    (2, N'Rúbrica de otra fase', N'RECHAZADO: 547', @ErrorFase),
    (3, N'Evaluación con asignación existente y sin idRubrica', N'ACEPTADO. Rúbrica obtenida de la asignación', NULL),
    (4, N'Evaluación con asignación inexistente', N'RECHAZADO: 547', @ErrorAsignacion),
    (5, N'Contexto duplicado de asignación', N'RECHAZADO: 2627', @ErrorContexto),
    (6, N'Correcciones 1 y 2', N'ACTIVAS EN EL CATÁLOGO', NULL)
) AS escenarios (orden, caso, resultado, detalle)
ORDER BY escenarios.orden;

SELECT @@TRANCOUNT AS transacciones_abiertas, N'ROLLBACK confirmado' AS resultado;
