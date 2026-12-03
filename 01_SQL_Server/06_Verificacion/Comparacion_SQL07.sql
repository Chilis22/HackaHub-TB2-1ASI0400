IF DB_NAME() <> N'HackaHub_TB2_Consultas_Academicas' THROW 51500,N'Base incorrecta.',1;
SET NOCOUNT ON;
GO
-- SQL-07 | Solo lectura
SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, r.titulo AS requisito,
       en.numeroVersion, en.fechaHoraEntrega, en.estado,
       CONVERT(bit, CASE WHEN en.numeroVersion = MAX(en.numeroVersion) OVER (
           PARTITION BY en.idProyecto, en.idRequisitoEntrega) THEN 1 ELSE 0 END) AS esUltimaVersion
FROM dbo.ENTREGA AS en
JOIN dbo.PROYECTO AS p ON p.idProyecto = en.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = en.idRequisitoEntrega
JOIN dbo.FASE AS f ON f.idFase = r.idFase AND f.idHackathon = h.idHackathon
ORDER BY h.nombre, p.nombre, p.idProyecto, f.orden, r.idRequisitoEntrega, en.numeroVersion;


GO
-- SQL-07 | Historial de versiones
-- Propósito: Mostramos todas las versiones de una entrega e identificamos la más reciente por requisito.
-- Parámetros: Ninguno.

SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, r.titulo AS requisito,
       en.numeroVersion, en.fechaHoraEntrega, en.estado,
       CONVERT(bit, CASE WHEN en.numeroVersion = (
           SELECT MAX(otra.numeroVersion)
           FROM dbo.ENTREGA AS otra
           WHERE otra.idProyecto = en.idProyecto
             AND otra.idRequisitoEntrega = en.idRequisitoEntrega
       ) THEN 1 ELSE 0 END) AS esUltimaVersion
FROM dbo.ENTREGA AS en
JOIN dbo.PROYECTO AS p ON p.idProyecto = en.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = en.idRequisitoEntrega
JOIN dbo.FASE AS f ON f.idFase = r.idFase AND f.idHackathon = h.idHackathon
ORDER BY h.nombre, p.nombre, p.idProyecto, f.orden, r.idRequisitoEntrega, en.numeroVersion;

GO
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO
PRINT 'MEDICION 1 Tecnica';
GO
-- SQL-07 | Solo lectura
SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, r.titulo AS requisito,
       en.numeroVersion, en.fechaHoraEntrega, en.estado,
       CONVERT(bit, CASE WHEN en.numeroVersion = MAX(en.numeroVersion) OVER (
           PARTITION BY en.idProyecto, en.idRequisitoEntrega) THEN 1 ELSE 0 END) AS esUltimaVersion
FROM dbo.ENTREGA AS en
JOIN dbo.PROYECTO AS p ON p.idProyecto = en.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = en.idRequisitoEntrega
JOIN dbo.FASE AS f ON f.idFase = r.idFase AND f.idHackathon = h.idHackathon
ORDER BY h.nombre, p.nombre, p.idProyecto, f.orden, r.idRequisitoEntrega, en.numeroVersion;


GO
PRINT 'MEDICION 1 Academica';
GO
-- SQL-07 | Historial de versiones
-- Propósito: Mostramos todas las versiones de una entrega e identificamos la más reciente por requisito.
-- Parámetros: Ninguno.

SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, r.titulo AS requisito,
       en.numeroVersion, en.fechaHoraEntrega, en.estado,
       CONVERT(bit, CASE WHEN en.numeroVersion = (
           SELECT MAX(otra.numeroVersion)
           FROM dbo.ENTREGA AS otra
           WHERE otra.idProyecto = en.idProyecto
             AND otra.idRequisitoEntrega = en.idRequisitoEntrega
       ) THEN 1 ELSE 0 END) AS esUltimaVersion
FROM dbo.ENTREGA AS en
JOIN dbo.PROYECTO AS p ON p.idProyecto = en.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = en.idRequisitoEntrega
JOIN dbo.FASE AS f ON f.idFase = r.idFase AND f.idHackathon = h.idHackathon
ORDER BY h.nombre, p.nombre, p.idProyecto, f.orden, r.idRequisitoEntrega, en.numeroVersion;

GO
PRINT 'MEDICION 2 Academica';
GO
-- SQL-07 | Historial de versiones
-- Propósito: Mostramos todas las versiones de una entrega e identificamos la más reciente por requisito.
-- Parámetros: Ninguno.

SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, r.titulo AS requisito,
       en.numeroVersion, en.fechaHoraEntrega, en.estado,
       CONVERT(bit, CASE WHEN en.numeroVersion = (
           SELECT MAX(otra.numeroVersion)
           FROM dbo.ENTREGA AS otra
           WHERE otra.idProyecto = en.idProyecto
             AND otra.idRequisitoEntrega = en.idRequisitoEntrega
       ) THEN 1 ELSE 0 END) AS esUltimaVersion
FROM dbo.ENTREGA AS en
JOIN dbo.PROYECTO AS p ON p.idProyecto = en.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = en.idRequisitoEntrega
JOIN dbo.FASE AS f ON f.idFase = r.idFase AND f.idHackathon = h.idHackathon
ORDER BY h.nombre, p.nombre, p.idProyecto, f.orden, r.idRequisitoEntrega, en.numeroVersion;

GO
PRINT 'MEDICION 2 Tecnica';
GO
-- SQL-07 | Solo lectura
SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, r.titulo AS requisito,
       en.numeroVersion, en.fechaHoraEntrega, en.estado,
       CONVERT(bit, CASE WHEN en.numeroVersion = MAX(en.numeroVersion) OVER (
           PARTITION BY en.idProyecto, en.idRequisitoEntrega) THEN 1 ELSE 0 END) AS esUltimaVersion
FROM dbo.ENTREGA AS en
JOIN dbo.PROYECTO AS p ON p.idProyecto = en.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = en.idRequisitoEntrega
JOIN dbo.FASE AS f ON f.idFase = r.idFase AND f.idHackathon = h.idHackathon
ORDER BY h.nombre, p.nombre, p.idProyecto, f.orden, r.idRequisitoEntrega, en.numeroVersion;


GO
PRINT 'MEDICION 3 Tecnica';
GO
-- SQL-07 | Solo lectura
SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, r.titulo AS requisito,
       en.numeroVersion, en.fechaHoraEntrega, en.estado,
       CONVERT(bit, CASE WHEN en.numeroVersion = MAX(en.numeroVersion) OVER (
           PARTITION BY en.idProyecto, en.idRequisitoEntrega) THEN 1 ELSE 0 END) AS esUltimaVersion
FROM dbo.ENTREGA AS en
JOIN dbo.PROYECTO AS p ON p.idProyecto = en.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = en.idRequisitoEntrega
JOIN dbo.FASE AS f ON f.idFase = r.idFase AND f.idHackathon = h.idHackathon
ORDER BY h.nombre, p.nombre, p.idProyecto, f.orden, r.idRequisitoEntrega, en.numeroVersion;


GO
PRINT 'MEDICION 3 Academica';
GO
-- SQL-07 | Historial de versiones
-- Propósito: Mostramos todas las versiones de una entrega e identificamos la más reciente por requisito.
-- Parámetros: Ninguno.

SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, r.titulo AS requisito,
       en.numeroVersion, en.fechaHoraEntrega, en.estado,
       CONVERT(bit, CASE WHEN en.numeroVersion = (
           SELECT MAX(otra.numeroVersion)
           FROM dbo.ENTREGA AS otra
           WHERE otra.idProyecto = en.idProyecto
             AND otra.idRequisitoEntrega = en.idRequisitoEntrega
       ) THEN 1 ELSE 0 END) AS esUltimaVersion
FROM dbo.ENTREGA AS en
JOIN dbo.PROYECTO AS p ON p.idProyecto = en.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.REQUISITO_ENTREGA AS r ON r.idRequisitoEntrega = en.idRequisitoEntrega
JOIN dbo.FASE AS f ON f.idFase = r.idFase AND f.idHackathon = h.idHackathon
ORDER BY h.nombre, p.nombre, p.idProyecto, f.orden, r.idRequisitoEntrega, en.numeroVersion;

GO
