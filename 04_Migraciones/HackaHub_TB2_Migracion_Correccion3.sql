-- Ejecutar conectado a HackaHub con las correcciones 1 y 2 aplicadas.
SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub'
    THROW 51501, N'Seleccione la base HackaHub.', 1;
IF @@TRANCOUNT <> 0 OR (@@OPTIONS & 2) = 2
    THROW 51502, N'Ejecute sin transacción abierta y con IMPLICIT_TRANSACTIONS OFF.', 1;

SET XACT_ABORT ON;

DECLARE @Rubrica int = OBJECT_ID(N'dbo.RUBRICA', N'U');
DECLARE @Asignacion int = OBJECT_ID(N'dbo.ASIGNACION_JURADO', N'U');
DECLARE @Evaluacion int = OBJECT_ID(N'dbo.EVALUACION', N'U');
DECLARE @Rubricas bigint, @Asignaciones bigint, @Evaluaciones bigint, @Copiadas bigint = 0;
DECLARE @Resultado nvarchar(60) = N'Corrección 3 aplicada';

IF @Rubrica IS NULL OR @Asignacion IS NULL OR @Evaluacion IS NULL
    THROW 51503, N'Faltan tablas requeridas.', 1;

IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints
    WHERE parent_object_id = OBJECT_ID(N'dbo.ENTREGA', N'U')
      AND name = N'CK_ENTREGA_AutorizacionExcepcion'
      AND is_disabled = 0 AND is_not_trusted = 0
      AND definition = N'([motivoExcepcion] IS NULL OR [idAutorizadoPor] IS NOT NULL)'
)
OR NOT EXISTS (
    SELECT 1 FROM sys.key_constraints AS uq
    JOIN sys.indexes AS i ON i.object_id = uq.parent_object_id AND i.index_id = uq.unique_index_id
    WHERE uq.parent_object_id = OBJECT_ID(N'dbo.REQUISITO_ENTREGA', N'U')
      AND uq.name = N'UQ_REQUISITO_ENTREGA_FaseTitulo' AND uq.type = 'UQ'
      AND i.is_disabled = 0 AND i.ignore_dup_key = 0
)
    THROW 51504, N'Las correcciones 1 y 2 deben estar activas.', 1;

SELECT @@SERVERNAME AS servidor, SERVERPROPERTY('ProductVersion') AS version,
       DB_NAME() AS base, ORIGINAL_LOGIN() AS login_original;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Estabilizar las tres tablas durante el diagnóstico, el traslado y el DDL.
    SELECT @Rubricas = COUNT_BIG(*) FROM dbo.RUBRICA WITH (TABLOCKX, HOLDLOCK);
    SELECT @Asignaciones = COUNT_BIG(*) FROM dbo.ASIGNACION_JURADO WITH (TABLOCKX, HOLDLOCK);
    SELECT @Evaluaciones = COUNT_BIG(*) FROM dbo.EVALUACION WITH (TABLOCKX, HOLDLOCK);

    SELECT @Rubricas AS rubricas_antes, @Asignaciones AS asignaciones_antes,
           @Evaluaciones AS evaluaciones_antes;

    DECLARE @ColumnaAnterior int = COLUMNPROPERTY(@Evaluacion, N'idRubrica', 'ColumnId');
    DECLARE @ColumnaNueva int = COLUMNPROPERTY(@Asignacion, N'idRubrica', 'ColumnId');
    DECLARE @FkAnterior int = OBJECT_ID(N'dbo.FK_RUBRICA_TO_EVALUACION', N'F');

    IF @ColumnaAnterior IS NULL
    BEGIN
        SET @Resultado = N'Corrección 3 existente y validada';
    END
    ELSE
    BEGIN
        IF @ColumnaNueva IS NOT NULL
           OR @FkAnterior IS NULL
           OR EXISTS (
               SELECT 1 FROM sys.objects
               WHERE schema_id = SCHEMA_ID(N'dbo')
                 AND name IN (N'UQ_RUBRICA_RubricaFase', N'FK_ASIGNACION_JURADO_RubricaFase')
           )
           OR NOT EXISTS (
               SELECT 1 FROM sys.foreign_keys
               WHERE object_id = @FkAnterior AND parent_object_id = @Evaluacion
                 AND referenced_object_id = @Rubrica
           )
           OR NOT EXISTS (
               SELECT 1 FROM sys.foreign_key_columns
               WHERE constraint_object_id = @FkAnterior AND constraint_column_id = 1
                 AND parent_column_id = @ColumnaAnterior
                 AND referenced_column_id = COLUMNPROPERTY(@Rubrica, N'idRubrica', 'ColumnId')
           )
           OR (SELECT COUNT(*) FROM sys.foreign_key_columns WHERE constraint_object_id = @FkAnterior) <> 1
            THROW 51505, N'El esquema de origen está incompleto o presenta un conflicto de nombres.', 1;

        IF EXISTS (
            SELECT 1 FROM sys.sql_expression_dependencies
            WHERE referenced_id = @Evaluacion AND referenced_minor_id IN (0, @ColumnaAnterior)
              AND referencing_id <> @FkAnterior
        )
        OR EXISTS (
            SELECT 1 FROM sys.sql_modules
            WHERE definition IS NULL
               OR (definition COLLATE Latin1_General_100_CI_AS LIKE N'%EVALUACION%'
                   AND definition COLLATE Latin1_General_100_CI_AS LIKE N'%idRubrica%')
        )
        OR EXISTS (
            SELECT 1 FROM sys.indexes AS i
            WHERE i.object_id = @Evaluacion AND (i.has_filter = 1 OR EXISTS (
                SELECT 1 FROM sys.index_columns AS ic WHERE ic.object_id = i.object_id
                  AND ic.index_id = i.index_id AND ic.column_id = @ColumnaAnterior
            ))
        )
        OR EXISTS (
            SELECT 1 FROM sys.foreign_key_columns
            WHERE constraint_object_id <> @FkAnterior
              AND ((parent_object_id = @Evaluacion AND parent_column_id = @ColumnaAnterior)
                   OR (referenced_object_id = @Evaluacion AND referenced_column_id = @ColumnaAnterior))
        )
        OR EXISTS (SELECT 1 FROM sys.triggers WHERE parent_id = @Asignacion AND is_disabled = 0)
            THROW 51506, N'Revise las dependencias antes de trasladar la rúbrica y eliminar la columna anterior.', 1;

        CREATE TABLE #RubricasAnteriores (
            idEvaluacion int NOT NULL PRIMARY KEY,
            idAsignacionJurado int NOT NULL,
            idRubrica int NOT NULL
        );

        EXEC sys.sp_executesql N'
            IF EXISTS (
                SELECT 1 FROM dbo.EVALUACION AS e
                LEFT JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = e.idAsignacionJurado
                LEFT JOIN dbo.RUBRICA AS r ON r.idRubrica = e.idRubrica
                WHERE a.idAsignacionJurado IS NULL OR r.idRubrica IS NULL OR r.idFase <> a.idFase
            )
                THROW 51507, N''Hay evaluaciones cuya rúbrica no corresponde a la fase asignada.'', 1;

            IF EXISTS (
                SELECT 1 FROM dbo.ASIGNACION_JURADO AS a
                WHERE NOT EXISTS (
                    SELECT 1 FROM dbo.EVALUACION AS e WHERE e.idAsignacionJurado = a.idAsignacionJurado
                )
            )
                THROW 51508, N''Hay asignaciones sin evaluación. Se requiere una decisión arquitectónica sobre sus rúbricas.'', 1;

            IF EXISTS (
                SELECT 1 FROM dbo.EVALUACION GROUP BY idAsignacionJurado
                HAVING COUNT_BIG(*) > 1
            )
                THROW 51509, N''Hay varias evaluaciones para una misma asignación.'', 1;

            INSERT INTO #RubricasAnteriores (idEvaluacion, idAsignacionJurado, idRubrica)
            SELECT idEvaluacion, idAsignacionJurado, idRubrica FROM dbo.EVALUACION;';

        ALTER TABLE dbo.RUBRICA
            ADD CONSTRAINT UQ_RUBRICA_RubricaFase UNIQUE (idRubrica, idFase);

        ALTER TABLE dbo.ASIGNACION_JURADO ADD idRubrica int NULL;

        EXEC sys.sp_executesql N'
            UPDATE a SET a.idRubrica = anterior.idRubrica
            FROM dbo.ASIGNACION_JURADO AS a
            JOIN #RubricasAnteriores AS anterior ON anterior.idAsignacionJurado = a.idAsignacionJurado;

            SET @Trasladadas = ROWCOUNT_BIG();

            IF EXISTS (
                SELECT 1 FROM #RubricasAnteriores AS anterior
                LEFT JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = anterior.idAsignacionJurado
                LEFT JOIN dbo.EVALUACION AS e ON e.idEvaluacion = anterior.idEvaluacion
                WHERE a.idRubrica IS NULL OR a.idRubrica <> anterior.idRubrica
                   OR e.idEvaluacion IS NULL OR e.idAsignacionJurado <> anterior.idAsignacionJurado
            )
                THROW 51510, N''No se pudo reconciliar la rúbrica con su evaluación anterior.'', 1;',
            N'@Trasladadas bigint OUTPUT', @Trasladadas = @Copiadas OUTPUT;

        IF @Copiadas <> @Asignaciones OR @Copiadas <> @Evaluaciones
            THROW 51511, N'El recuento de rúbricas copiadas no coincide con las asignaciones y evaluaciones.', 1;

        ALTER TABLE dbo.ASIGNACION_JURADO ALTER COLUMN idRubrica int NOT NULL;
        ALTER TABLE dbo.ASIGNACION_JURADO WITH CHECK
            ADD CONSTRAINT FK_ASIGNACION_JURADO_RubricaFase FOREIGN KEY (idRubrica, idFase)
            REFERENCES dbo.RUBRICA (idRubrica, idFase);

        ALTER TABLE dbo.EVALUACION DROP CONSTRAINT FK_RUBRICA_TO_EVALUACION;
        ALTER TABLE dbo.EVALUACION DROP COLUMN idRubrica;
    END;

    IF COL_LENGTH(N'dbo.EVALUACION', N'idRubrica') IS NOT NULL
       OR OBJECT_ID(N'dbo.FK_RUBRICA_TO_EVALUACION', N'F') IS NOT NULL
       OR NOT EXISTS (
           SELECT 1 FROM sys.columns
           WHERE object_id = @Asignacion AND name = N'idRubrica'
             AND is_nullable = 0 AND user_type_id = TYPE_ID(N'int')
       )
       OR NOT EXISTS (
           SELECT 1 FROM sys.foreign_keys AS fk
           JOIN sys.key_constraints AS uq ON uq.parent_object_id = fk.referenced_object_id
             AND uq.unique_index_id = fk.key_index_id
           JOIN sys.indexes AS i ON i.object_id = uq.parent_object_id AND i.index_id = uq.unique_index_id
           JOIN sys.foreign_key_columns AS rub ON rub.constraint_object_id = fk.object_id
             AND rub.constraint_column_id = 1
           JOIN sys.foreign_key_columns AS fase ON fase.constraint_object_id = fk.object_id
             AND fase.constraint_column_id = 2
           WHERE fk.parent_object_id = @Asignacion AND fk.referenced_object_id = @Rubrica
             AND fk.name = N'FK_ASIGNACION_JURADO_RubricaFase'
             AND fk.is_disabled = 0 AND fk.is_not_trusted = 0
             AND fk.delete_referential_action = 0 AND fk.update_referential_action = 0
             AND uq.name = N'UQ_RUBRICA_RubricaFase' AND uq.type = 'UQ'
             AND i.is_disabled = 0 AND i.ignore_dup_key = 0
             AND COL_NAME(@Asignacion, rub.parent_column_id) = N'idRubrica'
             AND COL_NAME(@Rubrica, rub.referenced_column_id) = N'idRubrica'
             AND COL_NAME(@Asignacion, fase.parent_column_id) = N'idFase'
             AND COL_NAME(@Rubrica, fase.referenced_column_id) = N'idFase'
             AND (SELECT COUNT(*) FROM sys.foreign_key_columns WHERE constraint_object_id = fk.object_id) = 2
       )
        THROW 51512, N'El esquema final no coincide con la corrección 3 aprobada.', 1;

    IF @Rubricas <> (SELECT COUNT_BIG(*) FROM dbo.RUBRICA)
       OR @Asignaciones <> (SELECT COUNT_BIG(*) FROM dbo.ASIGNACION_JURADO)
       OR @Evaluaciones <> (SELECT COUNT_BIG(*) FROM dbo.EVALUACION)
        THROW 51513, N'Cambió el número de registros durante la migración.', 1;

    IF OBJECT_ID(N'tempdb..#RubricasAnteriores') IS NOT NULL
        DROP TABLE #RubricasAnteriores;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;

SELECT @Resultado AS resultado, @Copiadas AS rubricas_trasladadas,
       @Rubricas AS rubricas_despues, @Asignaciones AS asignaciones_despues,
       @Evaluaciones AS evaluaciones_despues, @@TRANCOUNT AS transacciones_abiertas;
