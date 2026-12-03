-- HACKAHUB - INNOVACORE / TB2
-- CREACION DE TABLAS | SQL SERVER 2025 | ESQUEMA DEFINITIVO
-- ADVERTENCIA: debe existir la base HackaHub_TB2_Consultas_Academicas y no deben existir ya estas tablas.
-- No contiene DROP TABLE, DROP DATABASE ni INSERT.

USE [HackaHub_TB2_Consultas_Academicas];
GO

-- 01. TABLA PERSONA
CREATE TABLE PERSONA
(
    idPersona INT IDENTITY(1,1) NOT NULL,
    nombres NVARCHAR(120) NOT NULL,
    apellidos NVARCHAR(120) NOT NULL,
    correo NVARCHAR(254) NOT NULL,
    institucion NVARCHAR(180) NULL,
    fechaRegistro DATETIME2(0) NOT NULL CONSTRAINT DF_PERSONA_fechaRegistro DEFAULT (SYSDATETIME()),
    CONSTRAINT PK_PERSONA PRIMARY KEY (idPersona),
    CONSTRAINT UQ_PERSONA_correo UNIQUE (correo)
);
GO

-- 02. TABLA HACKATHON
CREATE TABLE HACKATHON
(
    idHackathon INT IDENTITY(1,1) NOT NULL,
    nombre NVARCHAR(180) NOT NULL,
    descripcion NVARCHAR(1000) NOT NULL,
    fechaInicio DATE NOT NULL,
    fechaFin DATE NOT NULL,
    fechaInicioInscripcion DATE NOT NULL,
    fechaFinInscripcion DATE NOT NULL,
    minimoIntegrantesEquipo INT NOT NULL,
    maximoIntegrantesEquipo INT NOT NULL,
    estado NVARCHAR(30) NOT NULL,
    fechaRegistro DATETIME2(0) NOT NULL CONSTRAINT DF_HACKATHON_fechaRegistro DEFAULT (SYSDATETIME()),
    CONSTRAINT PK_HACKATHON PRIMARY KEY (idHackathon),
    CONSTRAINT CK_HACKATHON_MinimoIntegrantes CHECK (minimoIntegrantesEquipo > 0),
    CONSTRAINT CK_HACKATHON_RangoIntegrantes CHECK (maximoIntegrantesEquipo >= minimoIntegrantesEquipo),
    CONSTRAINT CK_HACKATHON_RangoFechas CHECK (fechaFin >= fechaInicio),
    CONSTRAINT CK_HACKATHON_RangoInscripcion CHECK (fechaFinInscripcion >= fechaInicioInscripcion)
);
GO

-- 03. TABLA PARTICIPACION_HACKATHON
CREATE TABLE PARTICIPACION_HACKATHON
(
    idParticipacion INT IDENTITY(1,1) NOT NULL,
    idPersona INT NOT NULL,
    idHackathon INT NOT NULL,
    tipoRol NVARCHAR(30) NOT NULL,
    fechaRegistro DATETIME2(0) NOT NULL CONSTRAINT DF_PARTICIPACION_HACKATHON_fechaRegistro DEFAULT (SYSDATETIME()),
    estado NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_PARTICIPACION_HACKATHON PRIMARY KEY (idParticipacion),
    CONSTRAINT UQ_PARTICIPACION_PersonaHackathon UNIQUE (idPersona, idHackathon),
    CONSTRAINT CK_PARTICIPACION_TipoRol
        CHECK (
            tipoRol IN (
                N'Participante',
                N'Jurado',
                N'Organizador'
            )
        ),
    CONSTRAINT FK_PERSONA_TO_PARTICIPACION_HACKATHON
        FOREIGN KEY (idPersona)
        REFERENCES PERSONA(idPersona),
    CONSTRAINT FK_HACKATHON_TO_PARTICIPACION_HACKATHON
        FOREIGN KEY (idHackathon)
        REFERENCES HACKATHON(idHackathon)
);
GO

-- 04. TABLA RETO
CREATE TABLE RETO
(
    idReto INT IDENTITY(1,1) NOT NULL,
    idHackathon INT NOT NULL,
    nombre NVARCHAR(180) NOT NULL,
    descripcion NVARCHAR(1000) NOT NULL,
    estado NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_RETO PRIMARY KEY (idReto),
    CONSTRAINT UQ_RETO_HackathonNombre UNIQUE (idHackathon, nombre),
    CONSTRAINT FK_HACKATHON_TO_RETO
        FOREIGN KEY (idHackathon)
        REFERENCES HACKATHON(idHackathon)
);
GO

-- 05. TABLA FASE
CREATE TABLE FASE
(
    idFase INT IDENTITY(1,1) NOT NULL,
    idHackathon INT NOT NULL,
    nombre NVARCHAR(150) NOT NULL,
    descripcion NVARCHAR(1000) NULL,
    orden INT NOT NULL,
    fechaInicio DATETIME2(0) NOT NULL,
    fechaFin DATETIME2(0) NOT NULL,
    estado NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_FASE PRIMARY KEY (idFase),
    CONSTRAINT UQ_FASE_HackathonOrden UNIQUE (idHackathon, orden),
    CONSTRAINT CK_FASE_Orden CHECK (orden > 0),
    CONSTRAINT CK_FASE_RangoFechas CHECK (fechaFin >= fechaInicio),
    CONSTRAINT FK_HACKATHON_TO_FASE
        FOREIGN KEY (idHackathon)
        REFERENCES HACKATHON(idHackathon)
);
GO

-- 06. TABLA REQUISITO_ENTREGA
CREATE TABLE REQUISITO_ENTREGA
(
    idRequisitoEntrega INT IDENTITY(1,1) NOT NULL,
    idFase INT NOT NULL,
    titulo NVARCHAR(180) NOT NULL,
    descripcion NVARCHAR(1000) NOT NULL,
    fechaLimite DATETIME2(0) NOT NULL,
    obligatorio BIT NOT NULL,
    permiteActualizacion BIT NOT NULL,
    estado NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_REQUISITO_ENTREGA PRIMARY KEY (idRequisitoEntrega),
    CONSTRAINT UQ_REQUISITO_ENTREGA_FaseTitulo UNIQUE (idFase, titulo),
    CONSTRAINT FK_FASE_TO_REQUISITO_ENTREGA
        FOREIGN KEY (idFase)
        REFERENCES FASE(idFase)
);
GO

-- 07. TABLA EQUIPO
CREATE TABLE EQUIPO
(
    idEquipo INT IDENTITY(1,1) NOT NULL,
    idHackathon INT NOT NULL,
    nombre NVARCHAR(150) NOT NULL,
    fechaCreacion DATETIME2(0) NOT NULL CONSTRAINT DF_EQUIPO_fechaCreacion DEFAULT (SYSDATETIME()),
    estado NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_EQUIPO PRIMARY KEY (idEquipo),
    CONSTRAINT UQ_EQUIPO_HackathonNombre UNIQUE (idHackathon, nombre),
    CONSTRAINT FK_HACKATHON_TO_EQUIPO
        FOREIGN KEY (idHackathon)
        REFERENCES HACKATHON(idHackathon)
);
GO

-- 08. TABLA MIEMBRO_EQUIPO
CREATE TABLE MIEMBRO_EQUIPO
(
    idMiembroEquipo INT IDENTITY(1,1) NOT NULL,
    idEquipo INT NOT NULL,
    idParticipacion INT NOT NULL,
    rolEquipo NVARCHAR(50) NULL,
    fechaIngreso DATETIME2(0) NOT NULL CONSTRAINT DF_MIEMBRO_EQUIPO_fechaIngreso DEFAULT (SYSDATETIME()),
    fechaSalida DATETIME2(0) NULL,
    CONSTRAINT PK_MIEMBRO_EQUIPO PRIMARY KEY (idMiembroEquipo),
    CONSTRAINT CK_MIEMBRO_EQUIPO_Fechas CHECK (fechaSalida IS NULL OR fechaSalida >= fechaIngreso),
    CONSTRAINT FK_EQUIPO_TO_MIEMBRO_EQUIPO
        FOREIGN KEY (idEquipo)
        REFERENCES EQUIPO(idEquipo),
    CONSTRAINT FK_PARTICIPACION_HACKATHON_TO_MIEMBRO_EQUIPO
        FOREIGN KEY (idParticipacion)
        REFERENCES PARTICIPACION_HACKATHON(idParticipacion)
);
GO

-- 09. TABLA PROYECTO
CREATE TABLE PROYECTO
(
    idProyecto INT IDENTITY(1,1) NOT NULL,
    idEquipo INT NOT NULL,
    idReto INT NOT NULL,
    nombre NVARCHAR(180) NOT NULL,
    descripcion NVARCHAR(1000) NOT NULL,
    fechaRegistro DATETIME2(0) NOT NULL CONSTRAINT DF_PROYECTO_fechaRegistro DEFAULT (SYSDATETIME()),
    estado NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_PROYECTO PRIMARY KEY (idProyecto),
    CONSTRAINT UQ_PROYECTO_idEquipo UNIQUE (idEquipo),
    CONSTRAINT FK_EQUIPO_TO_PROYECTO
        FOREIGN KEY (idEquipo)
        REFERENCES EQUIPO(idEquipo),
    CONSTRAINT FK_RETO_TO_PROYECTO
        FOREIGN KEY (idReto)
        REFERENCES RETO(idReto)
);
GO

-- 10. TABLA ENTREGA
CREATE TABLE ENTREGA
(
    idEntrega INT IDENTITY(1,1) NOT NULL,
    idProyecto INT NOT NULL,
    idRequisitoEntrega INT NOT NULL,
    numeroVersion INT NOT NULL CONSTRAINT DF_ENTREGA_numeroVersion DEFAULT (1),
    fechaHoraEntrega DATETIME2(0) NOT NULL CONSTRAINT DF_ENTREGA_fechaHoraEntrega DEFAULT (SYSDATETIME()),
    estado NVARCHAR(30) NOT NULL,
    motivoExcepcion NVARCHAR(1000) NULL,
    idAutorizadoPor INT NULL,
    fechaAutorizacionExcepcion DATETIME2(0) NULL,
    CONSTRAINT PK_ENTREGA PRIMARY KEY (idEntrega),
    CONSTRAINT UQ_ENTREGA_ProyectoRequisitoVersion UNIQUE (idProyecto, idRequisitoEntrega, numeroVersion),
    CONSTRAINT CK_ENTREGA_NumeroVersion CHECK (numeroVersion > 0),
    CONSTRAINT CK_ENTREGA_AutorizacionExcepcion
        CHECK (
            motivoExcepcion IS NULL
            OR idAutorizadoPor IS NOT NULL
        ),
    CONSTRAINT FK_PROYECTO_TO_ENTREGA
        FOREIGN KEY (idProyecto)
        REFERENCES PROYECTO(idProyecto),
    CONSTRAINT FK_REQUISITO_ENTREGA_TO_ENTREGA
        FOREIGN KEY (idRequisitoEntrega)
        REFERENCES REQUISITO_ENTREGA(idRequisitoEntrega),
    CONSTRAINT FK_PARTICIPACION_HACKATHON_TO_ENTREGA
        FOREIGN KEY (idAutorizadoPor)
        REFERENCES PARTICIPACION_HACKATHON(idParticipacion)
);
GO

-- 11. TABLA RECURSO_ENTREGA
CREATE TABLE RECURSO_ENTREGA
(
    idRecursoEntrega INT IDENTITY(1,1) NOT NULL,
    idEntrega INT NOT NULL,
    nombre NVARCHAR(180) NOT NULL,
    tipoRecurso NVARCHAR(50) NOT NULL,
    ubicacion NVARCHAR(2048) NOT NULL,
    descripcion NVARCHAR(1000) NULL,
    fechaRegistro DATETIME2(0) NOT NULL CONSTRAINT DF_RECURSO_ENTREGA_fechaRegistro DEFAULT (SYSDATETIME()),
    CONSTRAINT PK_RECURSO_ENTREGA PRIMARY KEY (idRecursoEntrega),
    CONSTRAINT FK_ENTREGA_TO_RECURSO_ENTREGA
        FOREIGN KEY (idEntrega)
        REFERENCES ENTREGA(idEntrega)
);
GO

-- 12. TABLA RUBRICA
CREATE TABLE RUBRICA
(
    idRubrica INT IDENTITY(1,1) NOT NULL,
    idFase INT NOT NULL,
    idReto INT NULL,
    nombre NVARCHAR(180) NOT NULL,
    descripcion NVARCHAR(1000) NULL,
    fechaCreacion DATETIME2(0) NOT NULL CONSTRAINT DF_RUBRICA_fechaCreacion DEFAULT (SYSDATETIME()),
    estado NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_RUBRICA PRIMARY KEY (idRubrica),
    CONSTRAINT UQ_RUBRICA_RubricaFase UNIQUE (idRubrica, idFase),
    CONSTRAINT FK_FASE_TO_RUBRICA
        FOREIGN KEY (idFase)
        REFERENCES FASE(idFase),
    CONSTRAINT FK_RETO_TO_RUBRICA
        FOREIGN KEY (idReto)
        REFERENCES RETO(idReto)
);
GO

-- 13. TABLA CRITERIO
CREATE TABLE CRITERIO
(
    idCriterio INT IDENTITY(1,1) NOT NULL,
    idRubrica INT NOT NULL,
    nombre NVARCHAR(150) NOT NULL,
    descripcion NVARCHAR(1000) NULL,
    ponderacion DECIMAL(5,2) NOT NULL,
    puntajeMinimo DECIMAL(8,2) NOT NULL,
    puntajeMaximo DECIMAL(8,2) NOT NULL,
    orden INT NOT NULL,
    CONSTRAINT PK_CRITERIO PRIMARY KEY (idCriterio),
    CONSTRAINT UQ_CRITERIO_RubricaOrden UNIQUE (idRubrica, orden),
    CONSTRAINT CK_CRITERIO_Ponderacion CHECK (ponderacion >= 0),
    CONSTRAINT CK_CRITERIO_RangoPuntaje CHECK (puntajeMaximo >= puntajeMinimo),
    CONSTRAINT CK_CRITERIO_Orden CHECK (orden > 0),
    CONSTRAINT FK_RUBRICA_TO_CRITERIO
        FOREIGN KEY (idRubrica)
        REFERENCES RUBRICA(idRubrica)
);
GO

-- 14. TABLA ASIGNACION_JURADO
CREATE TABLE ASIGNACION_JURADO
(
    idAsignacionJurado INT IDENTITY(1,1) NOT NULL,
    idParticipacionJurado INT NOT NULL,
    idProyecto INT NOT NULL,
    idFase INT NOT NULL,
    fechaAsignacion DATETIME2(0) NOT NULL CONSTRAINT DF_ASIGNACION_JURADO_fechaAsignacion DEFAULT (SYSDATETIME()),
    idRubrica INT NOT NULL,
    CONSTRAINT PK_ASIGNACION_JURADO PRIMARY KEY (idAsignacionJurado),
    CONSTRAINT UQ_ASIGNACION_JURADO_Contexto UNIQUE (idParticipacionJurado, idProyecto, idFase),
    CONSTRAINT FK_PARTICIPACION_HACKATHON_TO_ASIGNACION_JURADO
        FOREIGN KEY (idParticipacionJurado)
        REFERENCES PARTICIPACION_HACKATHON(idParticipacion),
    CONSTRAINT FK_PROYECTO_TO_ASIGNACION_JURADO
        FOREIGN KEY (idProyecto)
        REFERENCES PROYECTO(idProyecto),
    CONSTRAINT FK_FASE_TO_ASIGNACION_JURADO
        FOREIGN KEY (idFase)
        REFERENCES FASE(idFase),
    CONSTRAINT FK_ASIGNACION_JURADO_RubricaFase
        FOREIGN KEY (idRubrica, idFase)
        REFERENCES RUBRICA(idRubrica, idFase)
);
GO

-- 15. TABLA EVALUACION
CREATE TABLE EVALUACION
(
    idEvaluacion INT IDENTITY(1,1) NOT NULL,
    idAsignacionJurado INT NOT NULL,
    fechaInicio DATETIME2(0) NULL,
    fechaFinalizacion DATETIME2(0) NULL,
    comentarioGeneral NVARCHAR(1000) NULL,
    estado NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_EVALUACION PRIMARY KEY (idEvaluacion),
    CONSTRAINT UQ_EVALUACION_idAsignacionJurado UNIQUE (idAsignacionJurado),
    CONSTRAINT CK_EVALUACION_Fechas CHECK (fechaFinalizacion IS NULL OR fechaInicio IS NULL OR fechaFinalizacion >= fechaInicio),
    CONSTRAINT FK_ASIGNACION_JURADO_TO_EVALUACION
        FOREIGN KEY (idAsignacionJurado)
        REFERENCES ASIGNACION_JURADO(idAsignacionJurado)
);
GO

-- 16. TABLA CALIFICACION_CRITERIO
CREATE TABLE CALIFICACION_CRITERIO
(
    idCalificacionCriterio INT IDENTITY(1,1) NOT NULL,
    idEvaluacion INT NOT NULL,
    idCriterio INT NOT NULL,
    puntaje DECIMAL(8,2) NOT NULL,
    observacion NVARCHAR(1000) NULL,
    CONSTRAINT PK_CALIFICACION_CRITERIO PRIMARY KEY (idCalificacionCriterio),
    CONSTRAINT UQ_CALIFICACION_EvaluacionCriterio UNIQUE (idEvaluacion, idCriterio),
    CONSTRAINT FK_EVALUACION_TO_CALIFICACION_CRITERIO
        FOREIGN KEY (idEvaluacion)
        REFERENCES EVALUACION(idEvaluacion),
    CONSTRAINT FK_CRITERIO_TO_CALIFICACION_CRITERIO
        FOREIGN KEY (idCriterio)
        REFERENCES CRITERIO(idCriterio)
);
GO

-- 17. TABLA HISTORIAL_EVALUACION
CREATE TABLE HISTORIAL_EVALUACION
(
    idHistorialEvaluacion INT IDENTITY(1,1) NOT NULL,
    idEvaluacion INT NOT NULL,
    idCriterio INT NULL,
    idResponsable INT NOT NULL,
    tipoCambio NVARCHAR(50) NOT NULL,
    campoModificado NVARCHAR(100) NOT NULL,
    valorAnterior NVARCHAR(1000) NULL,
    valorNuevo NVARCHAR(1000) NULL,
    fechaCambio DATETIME2(0) NOT NULL CONSTRAINT DF_HISTORIAL_EVALUACION_fechaCambio DEFAULT (SYSDATETIME()),
    motivoCambio NVARCHAR(1000) NULL,
    CONSTRAINT PK_HISTORIAL_EVALUACION PRIMARY KEY (idHistorialEvaluacion),
    CONSTRAINT FK_EVALUACION_TO_HISTORIAL_EVALUACION
        FOREIGN KEY (idEvaluacion)
        REFERENCES EVALUACION(idEvaluacion),
    CONSTRAINT FK_CRITERIO_TO_HISTORIAL_EVALUACION
        FOREIGN KEY (idCriterio)
        REFERENCES CRITERIO(idCriterio),
    CONSTRAINT FK_PARTICIPACION_HACKATHON_TO_HISTORIAL_EVALUACION
        FOREIGN KEY (idResponsable)
        REFERENCES PARTICIPACION_HACKATHON(idParticipacion)
);
GO

-- 18. TABLA RESULTADO
CREATE TABLE RESULTADO
(
    idResultado INT IDENTITY(1,1) NOT NULL,
    idProyecto INT NOT NULL,
    idFase INT NOT NULL,
    puntajeConsolidado DECIMAL(10,4) NOT NULL,
    fechaConsolidacion DATETIME2(0) NOT NULL CONSTRAINT DF_RESULTADO_fechaConsolidacion DEFAULT (SYSDATETIME()),
    fechaPublicacion DATETIME2(0) NULL,
    estado NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_RESULTADO PRIMARY KEY (idResultado),
    CONSTRAINT UQ_RESULTADO_ProyectoFase UNIQUE (idProyecto, idFase),
    CONSTRAINT FK_PROYECTO_TO_RESULTADO
        FOREIGN KEY (idProyecto)
        REFERENCES PROYECTO(idProyecto),
    CONSTRAINT FK_FASE_TO_RESULTADO
        FOREIGN KEY (idFase)
        REFERENCES FASE(idFase)
);
GO
