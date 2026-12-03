-- SQL-08 | Requisitos obligatorios pendientes
-- Propósito: Buscamos entregas obligatorias que faltan y distinguimos si el plazo ya venció.
-- Parámetros: @Evento, @Fase y @Corte al 2026-11-27.

DECLARE @Evento nvarchar(180) = N'Ciudades Accesibles 2026';
DECLARE @Fase nvarchar(150) = N'Demostración';
DECLARE @Corte datetime2(0) = CONVERT(datetime2(0), '2026-11-27T23:59:59', 126);

SELECT h.nombre AS evento, p.nombre AS proyecto, f.nombre AS fase, r.titulo AS requisito, r.fechaLimite,
       CASE WHEN @Corte > r.fechaLimite THEN N'Sin entrega, plazo vencido'
            ELSE N'Sin entrega, plazo vigente' END AS situacion
FROM dbo.PROYECTO AS p
JOIN dbo.EQUIPO AS e ON e.idEquipo = p.idEquipo
JOIN dbo.HACKATHON AS h ON h.idHackathon = e.idHackathon
JOIN dbo.FASE AS f ON f.idHackathon = h.idHackathon
JOIN dbo.REQUISITO_ENTREGA AS r ON r.idFase = f.idFase
WHERE h.nombre = @Evento AND f.nombre = @Fase AND r.obligatorio = 1
  AND p.fechaRegistro <= @Corte
  AND NOT EXISTS (
      SELECT 1 FROM dbo.ENTREGA AS en
      WHERE en.idProyecto = p.idProyecto AND en.idRequisitoEntrega = r.idRequisitoEntrega
        AND en.fechaHoraEntrega <= @Corte
  )
ORDER BY p.nombre, p.idProyecto, r.idRequisitoEntrega;
