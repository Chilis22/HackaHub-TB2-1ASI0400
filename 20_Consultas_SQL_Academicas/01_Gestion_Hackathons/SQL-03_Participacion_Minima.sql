-- SQL-03 | Eventos con participación mínima
-- Propósito: Buscamos eventos que alcancen el mínimo de participantes activos y contamos sus proyectos.
-- Parámetros: @MinimoParticipantes = 4.

EXEC dbo.usp_ReporteParticipacionEventos @MinimoParticipantes = 4;
