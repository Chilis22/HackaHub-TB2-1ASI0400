-- SQL-01 | Inscripciones abiertas
-- Propósito: Queremos saber qué hackathons reciben inscripciones en la fecha elegida.
-- Parámetros: @Fecha = 2026-11-27.

DECLARE @Fecha date = DATEFROMPARTS(2026, 11, 27);
SELECT idHackathon, nombre, estado, fechaInicioInscripcion, fechaFinInscripcion, fechaInicio, fechaFin
FROM dbo.HACKATHON
WHERE estado = N'Inscripciones abiertas'
  AND @Fecha BETWEEN fechaInicioInscripcion AND fechaFinInscripcion
ORDER BY fechaInicioInscripcion, idHackathon;
