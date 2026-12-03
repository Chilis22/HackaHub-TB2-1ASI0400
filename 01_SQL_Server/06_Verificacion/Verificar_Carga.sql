-- HACKAHUB - INNOVACORE / TB2
-- VERIFICACIÓN POSTERIOR A LA CARGA | SOLO LECTURA
-- Ejecutar sobre la base independiente, sin otras sesiones escribiendo datos.

SET NOCOUNT ON;

IF DB_NAME() <> N'HackaHub_TB2_Consultas_Academicas'
    THROW 51900, N'Seleccione la base independiente HackaHub_TB2_Consultas_Academicas.', 1;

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

DECLARE @Conteos TABLE (tabla SYSNAME, esperadas INT, observadas BIGINT);
INSERT INTO @Conteos (tabla, esperadas, observadas)
SELECT tabla, esperadas, observadas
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
) AS Inventario(tabla, esperadas, observadas);

SELECT tabla, esperadas, observadas
FROM @Conteos
ORDER BY tabla;

IF EXISTS (SELECT 1 FROM @Conteos WHERE esperadas <> observadas)
    THROW 51910, N'Los conteos del conjunto ficticio no coinciden.', 1;

-- C1-C4. Verificar que las restricciones críticas existen y están activas.
IF (SELECT COUNT(*) FROM sys.check_constraints
    WHERE name IN (N'CK_ENTREGA_AutorizacionExcepcion', N'CK_PARTICIPACION_TipoRol')
      AND parent_object_id IN (OBJECT_ID(N'dbo.ENTREGA'), OBJECT_ID(N'dbo.PARTICIPACION_HACKATHON'))
      AND is_disabled = 0 AND is_not_trusted = 0) <> 2
OR (SELECT COUNT(*) FROM sys.key_constraints AS k
    JOIN sys.indexes AS i ON i.object_id = k.parent_object_id AND i.index_id = k.unique_index_id
    WHERE k.name IN (N'UQ_FASE_HackathonOrden', N'UQ_REQUISITO_ENTREGA_FaseTitulo')
      AND k.parent_object_id IN (OBJECT_ID(N'dbo.FASE'), OBJECT_ID(N'dbo.REQUISITO_ENTREGA'))
      AND k.type = 'UQ' AND i.is_disabled = 0) <> 2
OR NOT EXISTS (
    SELECT 1 FROM sys.foreign_keys
    WHERE name = N'FK_ASIGNACION_JURADO_RubricaFase'
      AND parent_object_id = OBJECT_ID(N'dbo.ASIGNACION_JURADO')
      AND referenced_object_id = OBJECT_ID(N'dbo.RUBRICA')
      AND is_disabled = 0 AND is_not_trusted = 0
)
    THROW 51911, N'Falta una restricción crítica activa y validada.', 1;

IF EXISTS (
    SELECT 1 FROM dbo.PARTICIPACION_HACKATHON
    WHERE tipoRol NOT IN (N'Participante', N'Jurado', N'Organizador')
)
OR EXISTS (SELECT 1 FROM dbo.FASE GROUP BY idHackathon, orden HAVING COUNT(*) > 1)
OR EXISTS (SELECT 1 FROM dbo.REQUISITO_ENTREGA GROUP BY idFase, titulo HAVING COUNT(*) > 1)
    THROW 51912, N'Dominio de roles u orden y títulos por contexto incorrectos.', 1;

IF EXISTS (
    SELECT 1
    FROM dbo.MIEMBRO_EQUIPO AS m
    JOIN dbo.EQUIPO AS e ON e.idEquipo = m.idEquipo
    JOIN dbo.PARTICIPACION_HACKATHON AS p ON p.idParticipacion = m.idParticipacion
    WHERE p.idHackathon <> e.idHackathon OR p.tipoRol <> N'Participante'
       OR p.fechaRegistro > m.fechaIngreso OR e.fechaCreacion > m.fechaIngreso
)
OR EXISTS (
    SELECT 1
    FROM dbo.EQUIPO AS e
    JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
    LEFT JOIN dbo.MIEMBRO_EQUIPO AS m ON m.idEquipo = e.idEquipo AND m.fechaSalida IS NULL
    GROUP BY e.idEquipo, h.minimoIntegrantesEquipo, h.maximoIntegrantesEquipo
    HAVING COUNT(m.idMiembroEquipo) NOT BETWEEN h.minimoIntegrantesEquipo AND h.maximoIntegrantesEquipo
)
OR EXISTS (
    SELECT 1 FROM dbo.PROYECTO AS p
    JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
    JOIN dbo.RETO AS r ON r.idReto = p.idReto
    WHERE e.idHackathon <> r.idHackathon OR p.fechaRegistro < e.fechaCreacion
)
    THROW 51913, N'Membresía o contexto de proyecto inconsistente.', 1;

IF (SELECT COUNT(*) FROM dbo.ENTREGA WHERE motivoExcepcion IS NOT NULL) <> 1
OR EXISTS (
    SELECT 1 FROM dbo.ENTREGA AS e
    JOIN dbo.PROYECTO AS p ON p.idProyecto = e.idProyecto
    JOIN dbo.EQUIPO AS eq ON eq.idEquipo = p.idEquipo
    JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = e.idRequisitoEntrega
    JOIN dbo.FASE AS f ON f.idFase = r.idFase
    LEFT JOIN dbo.PARTICIPACION_HACKATHON AS a ON a.idParticipacion = e.idAutorizadoPor
    WHERE eq.idHackathon <> f.idHackathon OR e.fechaHoraEntrega < p.fechaRegistro
       OR e.fechaHoraEntrega NOT BETWEEN f.fechaInicio AND f.fechaFin
       OR (e.numeroVersion > 1 AND r.permiteActualizacion = 0)
       OR (e.fechaHoraEntrega > r.fechaLimite AND e.motivoExcepcion IS NULL)
       OR (e.motivoExcepcion IS NULL AND (e.idAutorizadoPor IS NOT NULL OR e.fechaAutorizacionExcepcion IS NOT NULL))
       OR (e.motivoExcepcion IS NOT NULL AND
           (a.idParticipacion IS NULL OR a.tipoRol <> N'Organizador' OR a.idHackathon <> f.idHackathon
            OR e.fechaAutorizacionExcepcion IS NULL OR e.fechaAutorizacionExcepcion > e.fechaHoraEntrega
            OR e.fechaAutorizacionExcepcion < a.fechaRegistro))
)
OR EXISTS (
    SELECT 1 FROM dbo.ENTREGA AS e
    WHERE e.numeroVersion > 1 AND NOT EXISTS (
        SELECT 1 FROM dbo.ENTREGA AS v
        WHERE v.idProyecto = e.idProyecto AND v.idRequisitoEntrega = e.idRequisitoEntrega
          AND v.numeroVersion = e.numeroVersion - 1 AND v.fechaHoraEntrega < e.fechaHoraEntrega
    )
)
OR EXISTS (
    SELECT 1 FROM dbo.RECURSO_ENTREGA AS r
    JOIN dbo.ENTREGA AS e ON e.idEntrega = r.idEntrega
    WHERE r.fechaRegistro < e.fechaHoraEntrega OR r.ubicacion NOT LIKE N'https://recursos.hackahub.example/%'
)
    THROW 51914, N'Entrega, versión, autorización o recurso inconsistente.', 1;

IF EXISTS (
    SELECT 1 FROM dbo.ASIGNACION_JURADO AS a
    JOIN dbo.PARTICIPACION_HACKATHON AS j ON j.idParticipacion = a.idParticipacionJurado
    JOIN dbo.FASE AS f ON f.idFase = a.idFase
    JOIN dbo.PROYECTO AS p ON p.idProyecto = a.idProyecto
    JOIN dbo.EQUIPO AS eq ON eq.idEquipo = p.idEquipo
    LEFT JOIN dbo.RUBRICA AS r ON r.idRubrica = a.idRubrica AND r.idFase = a.idFase
    WHERE r.idRubrica IS NULL OR j.tipoRol <> N'Jurado'
       OR j.idHackathon <> f.idHackathon OR eq.idHackathon <> f.idHackathon
       OR (r.idReto IS NOT NULL AND r.idReto <> p.idReto)
       OR a.fechaAsignacion NOT BETWEEN f.fechaInicio AND f.fechaFin
)
OR EXISTS (
    SELECT 1 FROM dbo.RUBRICA AS r
    LEFT JOIN dbo.CRITERIO AS c ON c.idRubrica = r.idRubrica
    GROUP BY r.idRubrica
    HAVING COUNT(c.idCriterio) <> 2 OR SUM(c.ponderacion) <> 100
)
    THROW 51915, N'Asignación de jurado, rúbrica o ponderación inconsistente.', 1;

IF EXISTS (
    SELECT 1 FROM dbo.CALIFICACION_CRITERIO AS cc
    JOIN dbo.CRITERIO AS c ON c.idCriterio = cc.idCriterio
    JOIN dbo.EVALUACION AS ev ON ev.idEvaluacion = cc.idEvaluacion
    JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = ev.idAsignacionJurado
    WHERE c.idRubrica <> a.idRubrica OR cc.puntaje NOT BETWEEN c.puntajeMinimo AND c.puntajeMaximo
       OR ev.estado = N'Pendiente'
)
OR EXISTS (
    SELECT 1 FROM dbo.EVALUACION AS ev
    JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = ev.idAsignacionJurado
    JOIN dbo.FASE AS f ON f.idFase = a.idFase
    WHERE ev.fechaInicio < a.fechaAsignacion OR ev.fechaFinalizacion > f.fechaFin
       OR (ev.estado = N'Pendiente' AND (ev.fechaInicio IS NOT NULL OR ev.fechaFinalizacion IS NOT NULL))
       OR (ev.estado = N'En curso' AND (ev.fechaInicio IS NULL OR ev.fechaFinalizacion IS NOT NULL))
       OR (ev.estado = N'Finalizada' AND (ev.fechaInicio IS NULL OR ev.fechaFinalizacion IS NULL OR
           (SELECT COUNT(*) FROM dbo.CALIFICACION_CRITERIO AS cc WHERE cc.idEvaluacion = ev.idEvaluacion) <> 2))
)
OR EXISTS (
    SELECT 1 FROM dbo.HISTORIAL_EVALUACION AS h
    JOIN dbo.EVALUACION AS ev ON ev.idEvaluacion = h.idEvaluacion
    JOIN dbo.ASIGNACION_JURADO AS a ON a.idAsignacionJurado = ev.idAsignacionJurado
    LEFT JOIN dbo.CALIFICACION_CRITERIO AS cc ON cc.idEvaluacion = ev.idEvaluacion AND cc.idCriterio = h.idCriterio
    WHERE h.idResponsable <> a.idParticipacionJurado OR ev.fechaInicio IS NULL
       OR h.fechaCambio < ev.fechaInicio OR h.fechaCambio > ev.fechaFinalizacion
       OR (h.idCriterio IS NOT NULL AND
           (cc.idCalificacionCriterio IS NULL OR TRY_CONVERT(DECIMAL(8,2), h.valorNuevo) IS NULL
            OR TRY_CONVERT(DECIMAL(8,2), h.valorNuevo) <> cc.puntaje))
       OR (h.campoModificado = N'estado' AND h.valorNuevo <> ev.estado)
)
    THROW 51916, N'Evaluación, calificación o historial inconsistente.', 1;

-- Recalcular el resultado con el promedio de las dos evaluaciones completas.
;WITH Puntajes AS (
    SELECT a.idProyecto, a.idFase, ev.idEvaluacion, ev.fechaFinalizacion,
           SUM(cc.puntaje * c.ponderacion / 100.0) AS puntaje
    FROM dbo.ASIGNACION_JURADO AS a
    JOIN dbo.EVALUACION AS ev ON ev.idAsignacionJurado = a.idAsignacionJurado
    JOIN dbo.CALIFICACION_CRITERIO AS cc ON cc.idEvaluacion = ev.idEvaluacion
    JOIN dbo.CRITERIO AS c ON c.idCriterio = cc.idCriterio
    WHERE ev.estado = N'Finalizada'
    GROUP BY a.idProyecto, a.idFase, ev.idEvaluacion, ev.fechaFinalizacion
),
Consolidados AS (
    SELECT idProyecto, idFase, COUNT(*) AS evaluaciones, MAX(fechaFinalizacion) AS ultimaFinalizacion,
           CONVERT(DECIMAL(10,4), AVG(puntaje)) AS puntaje
    FROM Puntajes
    GROUP BY idProyecto, idFase
)
SELECT COALESCE(r.idProyecto, c.idProyecto) AS idProyecto,
       COALESCE(r.idFase, c.idFase) AS idFase,
       r.puntajeConsolidado AS registrado, c.puntaje AS recalculado
FROM dbo.RESULTADO AS r
FULL JOIN Consolidados AS c ON c.idProyecto = r.idProyecto AND c.idFase = r.idFase
WHERE r.idResultado IS NULL OR c.idProyecto IS NULL OR c.evaluaciones <> 2
   OR r.puntajeConsolidado <> c.puntaje OR r.fechaConsolidacion < c.ultimaFinalizacion
   OR (r.estado = N'Publicado' AND (r.fechaPublicacion IS NULL OR r.fechaPublicacion < r.fechaConsolidacion))
   OR (r.estado = N'Consolidado' AND r.fechaPublicacion IS NOT NULL);

IF @@ROWCOUNT <> 0
    THROW 51917, N'Existen diferencias en los resultados consolidados.', 1;

PRINT N'Verificación completa del conjunto relacional.';
