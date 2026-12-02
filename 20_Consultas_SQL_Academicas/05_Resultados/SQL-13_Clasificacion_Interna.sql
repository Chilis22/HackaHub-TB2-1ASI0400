-- SQL-13 | Clasificación interna de proyectos
-- Propósito: Ordenamos los proyectos por puntaje dentro de cada evento y fase.
-- Parámetros: Ninguno.

SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, res.puntajeConsolidado,
       res.estado, res.fechaPublicacion,
       1 + (
           SELECT COUNT(DISTINCT superior.puntajeConsolidado)
           FROM dbo.RESULTADO AS superior
           INNER JOIN dbo.PROYECTO AS ps ON ps.idProyecto = superior.idProyecto
           INNER JOIN dbo.EQUIPO AS es ON es.idEquipo = ps.idEquipo
           WHERE es.idHackathon = h.idHackathon AND superior.idFase = f.idFase
             AND superior.puntajeConsolidado > res.puntajeConsolidado
       ) AS posicion
FROM dbo.RESULTADO AS res
JOIN dbo.PROYECTO AS p ON p.idProyecto = res.idProyecto
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.FASE AS f ON f.idFase = res.idFase AND f.idHackathon = h.idHackathon
ORDER BY h.nombre, h.idHackathon, f.orden, posicion, p.idProyecto;
