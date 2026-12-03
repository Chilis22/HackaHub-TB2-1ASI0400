-- SQL-05 | Capacidad disponible
-- Propósito: Buscamos equipos que todavía tienen plazas y comprobamos su tamaño.
-- Parámetros: @Fecha = 2026-11-27.

DECLARE @Fecha date = DATEFROMPARTS(2026, 11, 27);
DECLARE @FinDia datetime2(0) = DATEADD(day, 1, CONVERT(datetime2(0), @Fecha));

SELECT evento, idEquipo, equipo, miembrosActivos, minimo, maximo,
       CASE WHEN maximo > miembrosActivos THEN maximo - miembrosActivos ELSE 0 END AS plazasDisponibles,
       CASE WHEN miembrosActivos < minimo THEN N'Bajo mínimo'
            WHEN miembrosActivos > maximo THEN N'Sobre máximo' ELSE N'Conforme' END AS condicion
FROM (
    SELECT h.nombre AS evento, e.idEquipo, e.nombre AS equipo, COUNT(m.idMiembroEquipo) AS miembrosActivos,
           h.minimoIntegrantesEquipo AS minimo, h.maximoIntegrantesEquipo AS maximo
    FROM dbo.EQUIPO AS e
    JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
    LEFT JOIN dbo.MIEMBRO_EQUIPO AS m ON m.idEquipo = e.idEquipo
        AND m.fechaIngreso < @FinDia AND (m.fechaSalida IS NULL OR m.fechaSalida >= @FinDia)
    WHERE e.fechaCreacion < @FinDia
    GROUP BY h.nombre, e.idEquipo, e.nombre, h.minimoIntegrantesEquipo, h.maximoIntegrantesEquipo
) AS Capacidad
ORDER BY evento, equipo, idEquipo;
