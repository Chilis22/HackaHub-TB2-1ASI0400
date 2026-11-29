-- HACKAHUB - INNOVACORE / TB2
-- CARGA RELACIONAL | SQL SERVER | CANDIDATO PARA REVISIÓN
-- Corte del escenario: 2026-11-27 23:59:59. Ejecutar el archivo completo en una sola sesión.
-- Tras la aprobación, usar una base de prueba independiente con el DDL C1-C4 y sin filas.
-- Los valores IDENTITY se capturan al insertar. Las fechas son explícitas para reproducir el corte.

SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub_TB2_Carga_Prueba'
    THROW 51900, N'Seleccione la base independiente HackaHub_TB2_Carga_Prueba.', 1;

IF @@TRANCOUNT <> 0 OR (@@OPTIONS & 2) = 2
    THROW 51901, N'Ejecute sin transacción abierta y con IMPLICIT_TRANSACTIONS OFF.', 1;

IF OBJECT_ID(N'dbo.PERSONA', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.HACKATHON', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.PARTICIPACION_HACKATHON', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.RETO', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.FASE', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.REQUISITO_ENTREGA', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.EQUIPO', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.MIEMBRO_EQUIPO', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.PROYECTO', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.ENTREGA', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.RECURSO_ENTREGA', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.RUBRICA', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.CRITERIO', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.ASIGNACION_JURADO', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.EVALUACION', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.CALIFICACION_CRITERIO', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.HISTORIAL_EVALUACION', N'U') IS NULL
    OR     OBJECT_ID(N'dbo.RESULTADO', N'U') IS NULL
    THROW 51902, N'Faltan tablas del esquema vigente en dbo.', 1;

DECLARE @HabilitarCarga BIT = 0;
IF @HabilitarCarga <> 1
    THROW 51903, N'Carga deshabilitada hasta la aprobación del arquitecto.', 1;

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Mantener los bloqueos de comprobación hasta confirmar o revertir el lote.
    IF EXISTS (
        SELECT 1
        FROM (VALUES
        (N'PERSONA', (SELECT COUNT_BIG(*) FROM dbo.PERSONA WITH (UPDLOCK, HOLDLOCK))),
        (N'HACKATHON', (SELECT COUNT_BIG(*) FROM dbo.HACKATHON WITH (UPDLOCK, HOLDLOCK))),
        (N'PARTICIPACION_HACKATHON', (SELECT COUNT_BIG(*) FROM dbo.PARTICIPACION_HACKATHON WITH (UPDLOCK, HOLDLOCK))),
        (N'RETO', (SELECT COUNT_BIG(*) FROM dbo.RETO WITH (UPDLOCK, HOLDLOCK))),
        (N'FASE', (SELECT COUNT_BIG(*) FROM dbo.FASE WITH (UPDLOCK, HOLDLOCK))),
        (N'REQUISITO_ENTREGA', (SELECT COUNT_BIG(*) FROM dbo.REQUISITO_ENTREGA WITH (UPDLOCK, HOLDLOCK))),
        (N'EQUIPO', (SELECT COUNT_BIG(*) FROM dbo.EQUIPO WITH (UPDLOCK, HOLDLOCK))),
        (N'MIEMBRO_EQUIPO', (SELECT COUNT_BIG(*) FROM dbo.MIEMBRO_EQUIPO WITH (UPDLOCK, HOLDLOCK))),
        (N'PROYECTO', (SELECT COUNT_BIG(*) FROM dbo.PROYECTO WITH (UPDLOCK, HOLDLOCK))),
        (N'ENTREGA', (SELECT COUNT_BIG(*) FROM dbo.ENTREGA WITH (UPDLOCK, HOLDLOCK))),
        (N'RECURSO_ENTREGA', (SELECT COUNT_BIG(*) FROM dbo.RECURSO_ENTREGA WITH (UPDLOCK, HOLDLOCK))),
        (N'RUBRICA', (SELECT COUNT_BIG(*) FROM dbo.RUBRICA WITH (UPDLOCK, HOLDLOCK))),
        (N'CRITERIO', (SELECT COUNT_BIG(*) FROM dbo.CRITERIO WITH (UPDLOCK, HOLDLOCK))),
        (N'ASIGNACION_JURADO', (SELECT COUNT_BIG(*) FROM dbo.ASIGNACION_JURADO WITH (UPDLOCK, HOLDLOCK))),
        (N'EVALUACION', (SELECT COUNT_BIG(*) FROM dbo.EVALUACION WITH (UPDLOCK, HOLDLOCK))),
        (N'CALIFICACION_CRITERIO', (SELECT COUNT_BIG(*) FROM dbo.CALIFICACION_CRITERIO WITH (UPDLOCK, HOLDLOCK))),
        (N'HISTORIAL_EVALUACION', (SELECT COUNT_BIG(*) FROM dbo.HISTORIAL_EVALUACION WITH (UPDLOCK, HOLDLOCK))),
        (N'RESULTADO', (SELECT COUNT_BIG(*) FROM dbo.RESULTADO WITH (UPDLOCK, HOLDLOCK)))
        ) AS Inventario(tabla, filas)
        WHERE filas <> 0
    )
        THROW 51904, N'La carga exige que las 18 tablas estén vacías.', 1;

    -- 01. PERSONA (18 filas)
    -- Las variables @H, @P y sus derivados son referencias internas del lote.
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Ámbar', N'Perfil Sintético 1', N'perfil1@hackahub.example', NULL, N'2026-01-05T09:00:00');
    DECLARE @P1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Bruma', N'Perfil Sintético 2', N'perfil2@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Cobalto', N'Perfil Sintético 3', N'perfil3@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P3 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Duna', N'Perfil Sintético 4', N'perfil4@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P4 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Eco', N'Perfil Sintético 5', N'perfil5@hackahub.example', NULL, N'2026-01-05T09:00:00');
    DECLARE @P5 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Faro', N'Perfil Sintético 6', N'perfil6@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P6 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Grafito', N'Perfil Sintético 7', N'perfil7@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P7 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Helio', N'Perfil Sintético 8', N'perfil8@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P8 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Índigo', N'Perfil Sintético 9', N'perfil9@hackahub.example', NULL, N'2026-01-05T09:00:00');
    DECLARE @P9 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Jade', N'Perfil Sintético 10', N'perfil10@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P10 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Kuarzo', N'Perfil Sintético 11', N'perfil11@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P11 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Lumen', N'Perfil Sintético 12', N'perfil12@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P12 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Marea', N'Perfil Sintético 13', N'perfil13@hackahub.example', NULL, N'2026-01-05T09:00:00');
    DECLARE @P13 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Nimbo', N'Perfil Sintético 14', N'perfil14@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P14 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Ópalo', N'Perfil Sintético 15', N'perfil15@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P15 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Prisma', N'Perfil Sintético 16', N'perfil16@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P16 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Rocío', N'Perfil Sintético 17', N'perfil17@hackahub.example', NULL, N'2026-01-05T09:00:00');
    DECLARE @P17 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PERSONA
        (nombres, apellidos, correo, institucion, fechaRegistro)
    VALUES
        (N'Savia', N'Perfil Sintético 18', N'perfil18@hackahub.example', N'Laboratorio Ficticio Innova', N'2026-01-05T09:00:00');
    DECLARE @P18 INT = CONVERT(INT, SCOPE_IDENTITY());

    -- 02. HACKATHON (3 filas)
    INSERT INTO dbo.HACKATHON
        (nombre, descripcion, fechaInicio, fechaFin, fechaInicioInscripcion, fechaFinInscripcion, minimoIntegrantesEquipo, maximoIntegrantesEquipo, estado, fechaRegistro)
    VALUES
        (N'Laboratorio de Agua 2026', N'Encuentro ficticio de innovación aplicada. Laboratorio de Agua.', N'2026-04-22', N'2026-04-30', N'2026-03-15', N'2026-04-20', 2, 4, N'Finalizada', N'2026-03-10T09:00:00');
    DECLARE @H1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.HACKATHON
        (nombre, descripcion, fechaInicio, fechaFin, fechaInicioInscripcion, fechaFinInscripcion, minimoIntegrantesEquipo, maximoIntegrantesEquipo, estado, fechaRegistro)
    VALUES
        (N'Ciudades Accesibles 2026', N'Encuentro ficticio de innovación aplicada. Ciudades Accesibles.', N'2026-11-22', N'2026-11-30', N'2026-10-15', N'2026-11-20', 2, 4, N'En curso', N'2026-10-10T09:00:00');
    DECLARE @H2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.HACKATHON
        (nombre, descripcion, fechaInicio, fechaFin, fechaInicioInscripcion, fechaFinInscripcion, minimoIntegrantesEquipo, maximoIntegrantesEquipo, estado, fechaRegistro)
    VALUES
        (N'Energía Circular 2026', N'Encuentro ficticio de innovación aplicada. Energía Circular.', N'2026-12-22', N'2026-12-30', N'2026-11-15', N'2026-12-20', 2, 4, N'Inscripciones abiertas', N'2026-11-10T09:00:00');
    DECLARE @H3 INT = CONVERT(INT, SCOPE_IDENTITY());

    -- 03. PARTICIPACION_HACKATHON (19 filas)
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P1, @H1, N'Participante', N'2026-03-16T09:00:00', N'Activa');
    DECLARE @H1P1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P2, @H1, N'Participante', N'2026-03-16T09:00:00', N'Activa');
    DECLARE @H1P2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P3, @H1, N'Participante', N'2026-03-16T09:00:00', N'Activa');
    DECLARE @H1P3 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P4, @H1, N'Participante', N'2026-03-16T09:00:00', N'Activa');
    DECLARE @H1P4 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P11, @H1, N'Jurado', N'2026-03-16T09:00:00', N'Activa');
    DECLARE @H1P11 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P12, @H1, N'Jurado', N'2026-03-16T09:00:00', N'Activa');
    DECLARE @H1P12 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P13, @H1, N'Organizador', N'2026-03-16T09:00:00', N'Activa');
    DECLARE @H1P13 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P18, @H1, N'Participante', N'2026-03-16T09:00:00', N'Retirada');
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P5, @H2, N'Participante', N'2026-10-16T09:00:00', N'Activa');
    DECLARE @H2P5 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P6, @H2, N'Participante', N'2026-10-16T09:00:00', N'Activa');
    DECLARE @H2P6 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P7, @H2, N'Participante', N'2026-10-16T09:00:00', N'Activa');
    DECLARE @H2P7 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P8, @H2, N'Participante', N'2026-10-16T09:00:00', N'Activa');
    DECLARE @H2P8 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P11, @H2, N'Jurado', N'2026-10-16T09:00:00', N'Activa');
    DECLARE @H2P11 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P14, @H2, N'Jurado', N'2026-10-16T09:00:00', N'Activa');
    DECLARE @H2P14 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P15, @H2, N'Organizador', N'2026-10-16T09:00:00', N'Activa');
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P9, @H3, N'Participante', N'2026-11-16T09:00:00', N'Activa');
    DECLARE @H3P9 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P10, @H3, N'Participante', N'2026-11-16T09:00:00', N'Activa');
    DECLARE @H3P10 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PARTICIPACION_HACKATHON
        (idPersona, idHackathon, tipoRol, fechaRegistro, estado)
    VALUES
        (@P16, @H3, N'Jurado', N'2026-11-16T09:00:00', N'Activa'),
        (@P17, @H3, N'Organizador', N'2026-11-16T09:00:00', N'Activa');

    -- 04. RETO (5 filas)
    INSERT INTO dbo.RETO
        (idHackathon, nombre, descripcion, estado)
    VALUES
        (@H1, N'Ahorro hídrico', N'Proponer una solución para ahorro hídrico.', N'Cerrado');
    DECLARE @H1R1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.RETO
        (idHackathon, nombre, descripcion, estado)
    VALUES
        (@H1, N'Monitoreo de cuencas', N'Proponer una solución para monitoreo de cuencas.', N'Cerrado');
    DECLARE @H1R2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.RETO
        (idHackathon, nombre, descripcion, estado)
    VALUES
        (@H2, N'Movilidad accesible', N'Proponer una solución para movilidad accesible.', N'Activo');
    DECLARE @H2R1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.RETO
        (idHackathon, nombre, descripcion, estado)
    VALUES
        (@H2, N'Señalización inclusiva', N'Proponer una solución para señalización inclusiva.', N'Activo');
    DECLARE @H2R2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.RETO
        (idHackathon, nombre, descripcion, estado)
    VALUES
        (@H3, N'Eficiencia comunitaria', N'Proponer una solución para eficiencia comunitaria.', N'Activo');
    DECLARE @H3R1 INT = CONVERT(INT, SCOPE_IDENTITY());

    -- 05. FASE (6 filas)
    INSERT INTO dbo.FASE
        (idHackathon, nombre, descripcion, orden, fechaInicio, fechaFin, estado)
    VALUES
        (@H1, N'Prototipo', N'Iteración inicial', 1, N'2026-04-22T09:00:00', N'2026-04-25T20:00:00', N'Cerrada');
    DECLARE @H1F1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.FASE
        (idHackathon, nombre, descripcion, orden, fechaInicio, fechaFin, estado)
    VALUES
        (@H1, N'Demostración', N'Validación final', 2, N'2026-04-26T09:00:00', N'2026-04-30T20:00:00', N'Cerrada');
    DECLARE @H1F2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.FASE
        (idHackathon, nombre, descripcion, orden, fechaInicio, fechaFin, estado)
    VALUES
        (@H2, N'Prototipo', N'Iteración inicial', 1, N'2026-11-22T09:00:00', N'2026-11-25T20:00:00', N'Cerrada');
    DECLARE @H2F1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.FASE
        (idHackathon, nombre, descripcion, orden, fechaInicio, fechaFin, estado)
    VALUES
        (@H2, N'Demostración', N'Validación final', 2, N'2026-11-26T09:00:00', N'2026-11-30T20:00:00', N'En curso');
    DECLARE @H2F2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.FASE
        (idHackathon, nombre, descripcion, orden, fechaInicio, fechaFin, estado)
    VALUES
        (@H3, N'Prototipo', N'Iteración inicial', 1, N'2026-12-22T09:00:00', N'2026-12-25T20:00:00', N'Programada');
    DECLARE @H3F1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.FASE
        (idHackathon, nombre, descripcion, orden, fechaInicio, fechaFin, estado)
    VALUES
        (@H3, N'Demostración', N'Validación final', 2, N'2026-12-26T09:00:00', N'2026-12-30T20:00:00', N'Programada');
    DECLARE @H3F2 INT = CONVERT(INT, SCOPE_IDENTITY());

    -- 06. REQUISITO_ENTREGA (7 filas)
    INSERT INTO dbo.REQUISITO_ENTREGA
        (idFase, titulo, descripcion, fechaLimite, obligatorio, permiteActualizacion, estado)
    VALUES
        (@H1F1, N'Evidencia técnica', N'Prototipo y ficha técnica', N'2026-04-24T17:00:00', 1, 1, N'Cerrado');
    DECLARE @H1F1Req INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.REQUISITO_ENTREGA
        (idFase, titulo, descripcion, fechaLimite, obligatorio, permiteActualizacion, estado)
    VALUES
        (@H1F2, N'Evidencia técnica', N'Demostración y documentación', N'2026-04-29T17:00:00', 1, 0, N'Cerrado');
    DECLARE @H1F2Req INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.REQUISITO_ENTREGA
        (idFase, titulo, descripcion, fechaLimite, obligatorio, permiteActualizacion, estado)
    VALUES
        (@H2F1, N'Evidencia técnica', N'Prototipo y ficha técnica', N'2026-11-24T17:00:00', 1, 1, N'Cerrado');
    DECLARE @H2F1Req INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.REQUISITO_ENTREGA
        (idFase, titulo, descripcion, fechaLimite, obligatorio, permiteActualizacion, estado)
    VALUES
        (@H2F2, N'Evidencia técnica', N'Demostración y documentación', N'2026-11-29T17:00:00', 1, 0, N'Abierto');
    DECLARE @H2F2Req INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.REQUISITO_ENTREGA
        (idFase, titulo, descripcion, fechaLimite, obligatorio, permiteActualizacion, estado)
    VALUES
        (@H2F2, N'Anexo de accesibilidad', N'Lista voluntaria de pruebas', N'2026-11-29T17:00:00', 0, 0, N'Abierto'),
        (@H3F1, N'Evidencia técnica', N'Prototipo y ficha técnica', N'2026-12-24T17:00:00', 1, 1, N'Programado'),
        (@H3F2, N'Evidencia técnica', N'Demostración y documentación', N'2026-12-29T17:00:00', 1, 0, N'Programado');

    -- 07. EQUIPO (5 filas)
    INSERT INTO dbo.EQUIPO
        (idHackathon, nombre, fechaCreacion, estado)
    VALUES
        (@H1, N'Nube Azul', N'2026-04-18T09:00:00', N'Cerrado');
    DECLARE @H1T1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EQUIPO
        (idHackathon, nombre, fechaCreacion, estado)
    VALUES
        (@H1, N'Río Claro', N'2026-04-18T09:00:00', N'Cerrado');
    DECLARE @H1T2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EQUIPO
        (idHackathon, nombre, fechaCreacion, estado)
    VALUES
        (@H2, N'Vía Abierta', N'2026-11-18T09:00:00', N'Activo');
    DECLARE @H2T1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EQUIPO
        (idHackathon, nombre, fechaCreacion, estado)
    VALUES
        (@H2, N'Punto Común', N'2026-11-18T09:00:00', N'Activo');
    DECLARE @H2T2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EQUIPO
        (idHackathon, nombre, fechaCreacion, estado)
    VALUES
        (@H3, N'Circuito Vivo', N'2026-11-18T09:00:00', N'Activo');
    DECLARE @H3T1 INT = CONVERT(INT, SCOPE_IDENTITY());

    -- 08. MIEMBRO_EQUIPO (10 filas)
    INSERT INTO dbo.MIEMBRO_EQUIPO
        (idEquipo, idParticipacion, rolEquipo, fechaIngreso, fechaSalida)
    VALUES
        (@H1T1, @H1P1, N'Coordinación', N'2026-04-18T10:00:00', NULL),
        (@H1T1, @H1P2, N'Desarrollo', N'2026-04-18T10:00:00', NULL),
        (@H1T2, @H1P3, N'Coordinación', N'2026-04-18T10:00:00', NULL),
        (@H1T2, @H1P4, N'Desarrollo', N'2026-04-18T10:00:00', NULL),
        (@H2T1, @H2P5, N'Coordinación', N'2026-11-18T10:00:00', NULL),
        (@H2T1, @H2P6, N'Desarrollo', N'2026-11-18T10:00:00', NULL),
        (@H2T2, @H2P7, N'Coordinación', N'2026-11-18T10:00:00', NULL),
        (@H2T2, @H2P8, N'Desarrollo', N'2026-11-18T10:00:00', NULL),
        (@H3T1, @H3P9, N'Coordinación', N'2026-11-18T10:00:00', NULL),
        (@H3T1, @H3P10, N'Desarrollo', N'2026-11-18T10:00:00', NULL);

    -- 09. PROYECTO (5 filas)
    INSERT INTO dbo.PROYECTO
        (idEquipo, idReto, nombre, descripcion, fechaRegistro, estado)
    VALUES
        (@H1T1, @H1R1, N'Pulso Hídrico', N'Propuesta del equipo ficticio Nube Azul.', N'2026-04-19T09:00:00', N'Finalizado');
    DECLARE @H1Pro1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PROYECTO
        (idEquipo, idReto, nombre, descripcion, fechaRegistro, estado)
    VALUES
        (@H1T2, @H1R2, N'Mapa de Cuenca', N'Propuesta del equipo ficticio Río Claro.', N'2026-04-19T09:00:00', N'Finalizado');
    DECLARE @H1Pro2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PROYECTO
        (idEquipo, idReto, nombre, descripcion, fechaRegistro, estado)
    VALUES
        (@H2T1, @H2R1, N'Ruta Incluyente', N'Propuesta del equipo ficticio Vía Abierta.', N'2026-11-19T09:00:00', N'En desarrollo');
    DECLARE @H2Pro1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PROYECTO
        (idEquipo, idReto, nombre, descripcion, fechaRegistro, estado)
    VALUES
        (@H2T2, @H2R2, N'Señal Clara', N'Propuesta del equipo ficticio Punto Común.', N'2026-11-19T09:00:00', N'En desarrollo');
    DECLARE @H2Pro2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.PROYECTO
        (idEquipo, idReto, nombre, descripcion, fechaRegistro, estado)
    VALUES
        (@H3T1, @H3R1, N'Medidor Circular', N'Propuesta del equipo ficticio Circuito Vivo.', N'2026-11-19T09:00:00', N'Registrado');

    -- 10. ENTREGA (9 filas)
    INSERT INTO dbo.ENTREGA
        (idProyecto, idRequisitoEntrega, numeroVersion, fechaHoraEntrega, estado, motivoExcepcion, idAutorizadoPor, fechaAutorizacionExcepcion)
    VALUES
        (@H1Pro1, @H1F1Req, 1, N'2026-04-23T12:00:00', N'Sustituida', NULL, NULL, NULL);
    DECLARE @H1Pro1F1V1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ENTREGA
        (idProyecto, idRequisitoEntrega, numeroVersion, fechaHoraEntrega, estado, motivoExcepcion, idAutorizadoPor, fechaAutorizacionExcepcion)
    VALUES
        (@H1Pro1, @H1F1Req, 2, N'2026-04-24T12:00:00', N'Validada', NULL, NULL, NULL);
    DECLARE @H1Pro1F1V2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ENTREGA
        (idProyecto, idRequisitoEntrega, numeroVersion, fechaHoraEntrega, estado, motivoExcepcion, idAutorizadoPor, fechaAutorizacionExcepcion)
    VALUES
        (@H1Pro1, @H1F2Req, 1, N'2026-04-27T12:00:00', N'Validada', NULL, NULL, NULL);
    DECLARE @H1Pro1F2V1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ENTREGA
        (idProyecto, idRequisitoEntrega, numeroVersion, fechaHoraEntrega, estado, motivoExcepcion, idAutorizadoPor, fechaAutorizacionExcepcion)
    VALUES
        (@H1Pro2, @H1F1Req, 1, N'2026-04-23T12:00:00', N'Validada', NULL, NULL, NULL);
    DECLARE @H1Pro2F1V1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ENTREGA
        (idProyecto, idRequisitoEntrega, numeroVersion, fechaHoraEntrega, estado, motivoExcepcion, idAutorizadoPor, fechaAutorizacionExcepcion)
    VALUES
        (@H1Pro2, @H1F2Req, 1, N'2026-04-30T10:00:00', N'Validada', N'Interrupción del entorno ficticio de demostración', @H1P13, N'2026-04-29T18:00:00');
    DECLARE @H1Pro2F2V1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ENTREGA
        (idProyecto, idRequisitoEntrega, numeroVersion, fechaHoraEntrega, estado, motivoExcepcion, idAutorizadoPor, fechaAutorizacionExcepcion)
    VALUES
        (@H2Pro1, @H2F1Req, 1, N'2026-11-23T12:00:00', N'Sustituida', NULL, NULL, NULL);
    DECLARE @H2Pro1F1V1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ENTREGA
        (idProyecto, idRequisitoEntrega, numeroVersion, fechaHoraEntrega, estado, motivoExcepcion, idAutorizadoPor, fechaAutorizacionExcepcion)
    VALUES
        (@H2Pro1, @H2F1Req, 2, N'2026-11-24T12:00:00', N'Validada', NULL, NULL, NULL);
    DECLARE @H2Pro1F1V2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ENTREGA
        (idProyecto, idRequisitoEntrega, numeroVersion, fechaHoraEntrega, estado, motivoExcepcion, idAutorizadoPor, fechaAutorizacionExcepcion)
    VALUES
        (@H2Pro1, @H2F2Req, 1, N'2026-11-27T12:00:00', N'Recibida', NULL, NULL, NULL);
    DECLARE @H2Pro1F2V1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ENTREGA
        (idProyecto, idRequisitoEntrega, numeroVersion, fechaHoraEntrega, estado, motivoExcepcion, idAutorizadoPor, fechaAutorizacionExcepcion)
    VALUES
        (@H2Pro2, @H2F1Req, 1, N'2026-11-23T12:00:00', N'Validada', NULL, NULL, NULL);
    DECLARE @H2Pro2F1V1 INT = CONVERT(INT, SCOPE_IDENTITY());

    -- 11. RECURSO_ENTREGA (16 filas)
    INSERT INTO dbo.RECURSO_ENTREGA
        (idEntrega, nombre, tipoRecurso, ubicacion, descripcion, fechaRegistro)
    VALUES
        (@H1Pro1F1V1, N'Ficha técnica', N'Documento', N'https://recursos.hackahub.example/h1/p1/f1/v1/documento', NULL, N'2026-04-23T12:00:00'),
        (@H1Pro1F1V2, N'Ficha técnica', N'Documento', N'https://recursos.hackahub.example/h1/p1/f1/v2/documento', NULL, N'2026-04-24T12:00:00'),
        (@H1Pro1F1V2, N'Demostración grabada', N'Video', N'https://recursos.hackahub.example/h1/p1/f1/v2/video', NULL, N'2026-04-24T12:00:00'),
        (@H1Pro1F2V1, N'Ficha técnica', N'Documento', N'https://recursos.hackahub.example/h1/p1/f2/v1/documento', NULL, N'2026-04-27T12:00:00'),
        (@H1Pro1F2V1, N'Demostración grabada', N'Video', N'https://recursos.hackahub.example/h1/p1/f2/v1/video', NULL, N'2026-04-27T12:00:00'),
        (@H1Pro2F1V1, N'Ficha técnica', N'Documento', N'https://recursos.hackahub.example/h1/p2/f1/v1/documento', NULL, N'2026-04-23T12:00:00'),
        (@H1Pro2F1V1, N'Demostración grabada', N'Video', N'https://recursos.hackahub.example/h1/p2/f1/v1/video', NULL, N'2026-04-23T12:00:00'),
        (@H1Pro2F2V1, N'Ficha técnica', N'Documento', N'https://recursos.hackahub.example/h1/p2/f2/v1/documento', NULL, N'2026-04-30T10:00:00'),
        (@H1Pro2F2V1, N'Demostración grabada', N'Video', N'https://recursos.hackahub.example/h1/p2/f2/v1/video', NULL, N'2026-04-30T10:00:00'),
        (@H2Pro1F1V1, N'Ficha técnica', N'Documento', N'https://recursos.hackahub.example/h2/p1/f1/v1/documento', NULL, N'2026-11-23T12:00:00'),
        (@H2Pro1F1V2, N'Ficha técnica', N'Documento', N'https://recursos.hackahub.example/h2/p1/f1/v2/documento', NULL, N'2026-11-24T12:00:00'),
        (@H2Pro1F1V2, N'Demostración grabada', N'Video', N'https://recursos.hackahub.example/h2/p1/f1/v2/video', NULL, N'2026-11-24T12:00:00'),
        (@H2Pro1F2V1, N'Ficha técnica', N'Documento', N'https://recursos.hackahub.example/h2/p1/f2/v1/documento', NULL, N'2026-11-27T12:00:00'),
        (@H2Pro1F2V1, N'Demostración grabada', N'Video', N'https://recursos.hackahub.example/h2/p1/f2/v1/video', NULL, N'2026-11-27T12:00:00'),
        (@H2Pro2F1V1, N'Ficha técnica', N'Documento', N'https://recursos.hackahub.example/h2/p2/f1/v1/documento', NULL, N'2026-11-23T12:00:00'),
        (@H2Pro2F1V1, N'Demostración grabada', N'Video', N'https://recursos.hackahub.example/h2/p2/f1/v1/video', NULL, N'2026-11-23T12:00:00');

    -- 12. RUBRICA (6 filas)
    INSERT INTO dbo.RUBRICA
        (idFase, idReto, nombre, descripcion, fechaCreacion, estado)
    VALUES
        (@H1F1, NULL, N'Calidad de prototipo', N'Escala de 0 a 100 por criterio', N'2026-03-18T09:00:00', N'Vigente');
    DECLARE @H1F1Rub INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.RUBRICA
        (idFase, idReto, nombre, descripcion, fechaCreacion, estado)
    VALUES
        (@H1F2, NULL, N'Calidad de demostración', N'Escala de 0 a 100 por criterio', N'2026-03-18T09:00:00', N'Vigente');
    DECLARE @H1F2Rub INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.RUBRICA
        (idFase, idReto, nombre, descripcion, fechaCreacion, estado)
    VALUES
        (@H2F1, NULL, N'Calidad de prototipo', N'Escala de 0 a 100 por criterio', N'2026-10-18T09:00:00', N'Vigente');
    DECLARE @H2F1Rub INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.RUBRICA
        (idFase, idReto, nombre, descripcion, fechaCreacion, estado)
    VALUES
        (@H2F2, @H2R1, N'Calidad de demostración', N'Escala de 0 a 100 por criterio', N'2026-10-18T09:00:00', N'Vigente');
    DECLARE @H2F2Rub INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.RUBRICA
        (idFase, idReto, nombre, descripcion, fechaCreacion, estado)
    VALUES
        (@H3F1, NULL, N'Calidad de prototipo', N'Escala de 0 a 100 por criterio', N'2026-11-18T09:00:00', N'Borrador');
    DECLARE @H3F1Rub INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.RUBRICA
        (idFase, idReto, nombre, descripcion, fechaCreacion, estado)
    VALUES
        (@H3F2, NULL, N'Calidad de demostración', N'Escala de 0 a 100 por criterio', N'2026-11-18T09:00:00', N'Borrador');
    DECLARE @H3F2Rub INT = CONVERT(INT, SCOPE_IDENTITY());

    -- 13. CRITERIO (12 filas)
    INSERT INTO dbo.CRITERIO
        (idRubrica, nombre, descripcion, ponderacion, puntajeMinimo, puntajeMaximo, orden)
    VALUES
        (@H1F1Rub, N'Solidez técnica', NULL, 60, 0, 100, 1);
    DECLARE @H1F1RubC1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.CRITERIO
        (idRubrica, nombre, descripcion, ponderacion, puntajeMinimo, puntajeMaximo, orden)
    VALUES
        (@H1F1Rub, N'Impacto', NULL, 40, 0, 100, 2);
    DECLARE @H1F1RubC2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.CRITERIO
        (idRubrica, nombre, descripcion, ponderacion, puntajeMinimo, puntajeMaximo, orden)
    VALUES
        (@H1F2Rub, N'Solidez técnica', NULL, 60, 0, 100, 1);
    DECLARE @H1F2RubC1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.CRITERIO
        (idRubrica, nombre, descripcion, ponderacion, puntajeMinimo, puntajeMaximo, orden)
    VALUES
        (@H1F2Rub, N'Impacto', NULL, 40, 0, 100, 2);
    DECLARE @H1F2RubC2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.CRITERIO
        (idRubrica, nombre, descripcion, ponderacion, puntajeMinimo, puntajeMaximo, orden)
    VALUES
        (@H2F1Rub, N'Solidez técnica', NULL, 60, 0, 100, 1);
    DECLARE @H2F1RubC1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.CRITERIO
        (idRubrica, nombre, descripcion, ponderacion, puntajeMinimo, puntajeMaximo, orden)
    VALUES
        (@H2F1Rub, N'Impacto', NULL, 40, 0, 100, 2);
    DECLARE @H2F1RubC2 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.CRITERIO
        (idRubrica, nombre, descripcion, ponderacion, puntajeMinimo, puntajeMaximo, orden)
    VALUES
        (@H2F2Rub, N'Solidez técnica', NULL, 60, 0, 100, 1);
    DECLARE @H2F2RubC1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.CRITERIO
        (idRubrica, nombre, descripcion, ponderacion, puntajeMinimo, puntajeMaximo, orden)
    VALUES
        (@H2F2Rub, N'Impacto', NULL, 40, 0, 100, 2),
        (@H3F1Rub, N'Solidez técnica', NULL, 60, 0, 100, 1),
        (@H3F1Rub, N'Impacto', NULL, 40, 0, 100, 2),
        (@H3F2Rub, N'Solidez técnica', NULL, 60, 0, 100, 1),
        (@H3F2Rub, N'Impacto', NULL, 40, 0, 100, 2);

    -- 14. ASIGNACION_JURADO (14 filas)
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H1P11, @H1Pro1, @H1F1, N'2026-04-25T14:00:00', @H1F1Rub);
    DECLARE @H1Pro1F1A0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H1P12, @H1Pro1, @H1F1, N'2026-04-25T14:00:00', @H1F1Rub);
    DECLARE @H1Pro1F1A1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H1P11, @H1Pro1, @H1F2, N'2026-04-29T14:00:00', @H1F2Rub);
    DECLARE @H1Pro1F2A0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H1P12, @H1Pro1, @H1F2, N'2026-04-29T14:00:00', @H1F2Rub);
    DECLARE @H1Pro1F2A1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H1P11, @H1Pro2, @H1F1, N'2026-04-25T14:00:00', @H1F1Rub);
    DECLARE @H1Pro2F1A0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H1P12, @H1Pro2, @H1F1, N'2026-04-25T14:00:00', @H1F1Rub);
    DECLARE @H1Pro2F1A1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H1P11, @H1Pro2, @H1F2, N'2026-04-30T14:00:00', @H1F2Rub);
    DECLARE @H1Pro2F2A0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H1P12, @H1Pro2, @H1F2, N'2026-04-30T14:00:00', @H1F2Rub);
    DECLARE @H1Pro2F2A1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H2P11, @H2Pro1, @H2F1, N'2026-11-25T14:00:00', @H2F1Rub);
    DECLARE @H2Pro1F1A0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H2P14, @H2Pro1, @H2F1, N'2026-11-25T14:00:00', @H2F1Rub);
    DECLARE @H2Pro1F1A1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H2P11, @H2Pro1, @H2F2, N'2026-11-27T14:00:00', @H2F2Rub);
    DECLARE @H2Pro1F2A0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H2P14, @H2Pro1, @H2F2, N'2026-11-27T14:00:00', @H2F2Rub);
    DECLARE @H2Pro1F2A1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H2P11, @H2Pro2, @H2F1, N'2026-11-25T14:00:00', @H2F1Rub);
    DECLARE @H2Pro2F1A0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.ASIGNACION_JURADO
        (idParticipacionJurado, idProyecto, idFase, fechaAsignacion, idRubrica)
    VALUES
        (@H2P14, @H2Pro2, @H2F1, N'2026-11-25T14:00:00', @H2F1Rub);
    DECLARE @H2Pro2F1A1 INT = CONVERT(INT, SCOPE_IDENTITY());

    -- 15. EVALUACION (14 filas)
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H1Pro1F1A0, N'2026-04-25T15:00:00', N'2026-04-25T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H1Pro1F1E0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H1Pro1F1A1, N'2026-04-25T15:00:00', N'2026-04-25T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H1Pro1F1E1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H1Pro1F2A0, N'2026-04-29T15:00:00', N'2026-04-29T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H1Pro1F2E0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H1Pro1F2A1, N'2026-04-29T15:00:00', N'2026-04-29T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H1Pro1F2E1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H1Pro2F1A0, N'2026-04-25T15:00:00', N'2026-04-25T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H1Pro2F1E0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H1Pro2F1A1, N'2026-04-25T15:00:00', N'2026-04-25T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H1Pro2F1E1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H1Pro2F2A0, N'2026-04-30T15:00:00', N'2026-04-30T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H1Pro2F2E0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H1Pro2F2A1, N'2026-04-30T15:00:00', N'2026-04-30T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H1Pro2F2E1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H2Pro1F1A0, N'2026-11-25T15:00:00', N'2026-11-25T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H2Pro1F1E0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H2Pro1F1A1, N'2026-11-25T15:00:00', N'2026-11-25T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H2Pro1F1E1 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H2Pro1F2A0, N'2026-11-27T15:00:00', NULL, NULL, N'En curso');
    DECLARE @H2Pro1F2E0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H2Pro1F2A1, NULL, NULL, NULL, N'Pendiente');
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H2Pro2F1A0, N'2026-11-25T15:00:00', N'2026-11-25T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H2Pro2F1E0 INT = CONVERT(INT, SCOPE_IDENTITY());
    INSERT INTO dbo.EVALUACION
        (idAsignacionJurado, fechaInicio, fechaFinalizacion, comentarioGeneral, estado)
    VALUES
        (@H2Pro2F1A1, N'2026-11-25T15:00:00', N'2026-11-25T17:00:00', N'Revisión de la evidencia recibida.', N'Finalizada');
    DECLARE @H2Pro2F1E1 INT = CONVERT(INT, SCOPE_IDENTITY());

    -- 16. CALIFICACION_CRITERIO (25 filas)
    INSERT INTO dbo.CALIFICACION_CRITERIO
        (idEvaluacion, idCriterio, puntaje, observacion)
    VALUES
        (@H1Pro1F1E0, @H1F1RubC1, 81, N'Demostración técnica revisada.'),
        (@H1Pro1F1E0, @H1F1RubC2, 76, NULL),
        (@H1Pro1F1E1, @H1F1RubC1, 83, N'Demostración técnica revisada.'),
        (@H1Pro1F1E1, @H1F1RubC2, 79, NULL),
        (@H1Pro1F2E0, @H1F2RubC1, 84, N'Demostración técnica revisada.'),
        (@H1Pro1F2E0, @H1F2RubC2, 79, NULL),
        (@H1Pro1F2E1, @H1F2RubC1, 86, N'Demostración técnica revisada.'),
        (@H1Pro1F2E1, @H1F2RubC2, 82, NULL),
        (@H1Pro2F1E0, @H1F1RubC1, 77, N'Demostración técnica revisada.'),
        (@H1Pro2F1E0, @H1F1RubC2, 72, NULL),
        (@H1Pro2F1E1, @H1F1RubC1, 79, N'Demostración técnica revisada.'),
        (@H1Pro2F1E1, @H1F1RubC2, 75, NULL),
        (@H1Pro2F2E0, @H1F2RubC1, 80, N'Demostración técnica revisada.'),
        (@H1Pro2F2E0, @H1F2RubC2, 75, NULL),
        (@H1Pro2F2E1, @H1F2RubC1, 82, N'Demostración técnica revisada.'),
        (@H1Pro2F2E1, @H1F2RubC2, 78, NULL),
        (@H2Pro1F1E0, @H2F1RubC1, 83, N'Demostración técnica revisada.'),
        (@H2Pro1F1E0, @H2F1RubC2, 78, NULL),
        (@H2Pro1F1E1, @H2F1RubC1, 85, N'Demostración técnica revisada.'),
        (@H2Pro1F1E1, @H2F1RubC2, 81, NULL),
        (@H2Pro1F2E0, @H2F2RubC1, 86, N'Demostración técnica revisada.'),
        (@H2Pro2F1E0, @H2F1RubC1, 79, N'Demostración técnica revisada.'),
        (@H2Pro2F1E0, @H2F1RubC2, 74, NULL),
        (@H2Pro2F1E1, @H2F1RubC1, 81, N'Demostración técnica revisada.'),
        (@H2Pro2F1E1, @H2F1RubC2, 77, NULL);

    -- 17. HISTORIAL_EVALUACION (7 filas)
    INSERT INTO dbo.HISTORIAL_EVALUACION
        (idEvaluacion, idCriterio, idResponsable, tipoCambio, campoModificado, valorAnterior, valorNuevo, fechaCambio, motivoCambio)
    VALUES
        (@H1Pro1F1E0, @H1F1RubC1, @H1P11, N'Ajuste', N'puntaje', N'79', N'81', N'2026-04-25T16:00:00', N'Evidencia técnica verificada.'),
        (@H1Pro1F1E0, NULL, @H1P11, N'Cierre', N'estado', N'En curso', N'Finalizada', N'2026-04-25T17:00:00', NULL),
        (@H1Pro1F2E0, @H1F2RubC1, @H1P11, N'Ajuste', N'puntaje', N'82', N'84', N'2026-04-29T16:00:00', N'Evidencia técnica verificada.'),
        (@H1Pro1F2E0, NULL, @H1P11, N'Cierre', N'estado', N'En curso', N'Finalizada', N'2026-04-29T17:00:00', NULL),
        (@H2Pro1F1E0, @H2F1RubC1, @H2P11, N'Ajuste', N'puntaje', N'81', N'83', N'2026-11-25T16:00:00', N'Evidencia técnica verificada.'),
        (@H2Pro1F1E0, NULL, @H2P11, N'Cierre', N'estado', N'En curso', N'Finalizada', N'2026-11-25T17:00:00', NULL),
        (@H2Pro1F2E0, @H2F2RubC1, @H2P11, N'Ajuste', N'puntaje', N'84', N'86', N'2026-11-27T16:00:00', N'Evidencia técnica verificada.');

    -- 18. RESULTADO (6 filas)
    INSERT INTO dbo.RESULTADO
        (idProyecto, idFase, puntajeConsolidado, fechaConsolidacion, fechaPublicacion, estado)
    VALUES
        (@H1Pro1, @H1F1, 80.2, N'2026-04-25T18:00:00', N'2026-04-25T19:00:00', N'Publicado'),
        (@H1Pro1, @H1F2, 83.2, N'2026-04-30T18:00:00', N'2026-04-30T19:00:00', N'Publicado'),
        (@H1Pro2, @H1F1, 76.2, N'2026-04-25T18:00:00', N'2026-04-25T19:00:00', N'Publicado'),
        (@H1Pro2, @H1F2, 79.2, N'2026-04-30T18:00:00', N'2026-04-30T19:00:00', N'Publicado'),
        (@H2Pro1, @H2F1, 82.2, N'2026-11-25T18:00:00', N'2026-11-25T19:00:00', N'Publicado'),
        (@H2Pro2, @H2F1, 78.2, N'2026-11-25T18:00:00', NULL, N'Consolidado');

    IF EXISTS (
        SELECT 1
        FROM (VALUES
        (N'PERSONA', 18, (SELECT COUNT_BIG(*) FROM dbo.PERSONA)),
        (N'HACKATHON', 3, (SELECT COUNT_BIG(*) FROM dbo.HACKATHON)),
        (N'PARTICIPACION_HACKATHON', 19, (SELECT COUNT_BIG(*) FROM dbo.PARTICIPACION_HACKATHON)),
        (N'RETO', 5, (SELECT COUNT_BIG(*) FROM dbo.RETO)),
        (N'FASE', 6, (SELECT COUNT_BIG(*) FROM dbo.FASE)),
        (N'REQUISITO_ENTREGA', 7, (SELECT COUNT_BIG(*) FROM dbo.REQUISITO_ENTREGA)),
        (N'EQUIPO', 5, (SELECT COUNT_BIG(*) FROM dbo.EQUIPO)),
        (N'MIEMBRO_EQUIPO', 10, (SELECT COUNT_BIG(*) FROM dbo.MIEMBRO_EQUIPO)),
        (N'PROYECTO', 5, (SELECT COUNT_BIG(*) FROM dbo.PROYECTO)),
        (N'ENTREGA', 9, (SELECT COUNT_BIG(*) FROM dbo.ENTREGA)),
        (N'RECURSO_ENTREGA', 16, (SELECT COUNT_BIG(*) FROM dbo.RECURSO_ENTREGA)),
        (N'RUBRICA', 6, (SELECT COUNT_BIG(*) FROM dbo.RUBRICA)),
        (N'CRITERIO', 12, (SELECT COUNT_BIG(*) FROM dbo.CRITERIO)),
        (N'ASIGNACION_JURADO', 14, (SELECT COUNT_BIG(*) FROM dbo.ASIGNACION_JURADO)),
        (N'EVALUACION', 14, (SELECT COUNT_BIG(*) FROM dbo.EVALUACION)),
        (N'CALIFICACION_CRITERIO', 25, (SELECT COUNT_BIG(*) FROM dbo.CALIFICACION_CRITERIO)),
        (N'HISTORIAL_EVALUACION', 7, (SELECT COUNT_BIG(*) FROM dbo.HISTORIAL_EVALUACION)),
        (N'RESULTADO', 6, (SELECT COUNT_BIG(*) FROM dbo.RESULTADO))
        ) AS Inventario(tabla, esperadas, observadas)
        WHERE esperadas <> observadas
    )
        THROW 51905, N'La carga no produjo los conteos esperados.', 1;

    COMMIT TRANSACTION;
    PRINT N'Carga confirmada. Ejecute HackaHub_TB2_Verificar_Carga.sql en esta base.';
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;
