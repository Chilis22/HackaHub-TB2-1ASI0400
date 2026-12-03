-- SQL-06 | Composición de equipos con cursor
-- Propósito: Revisamos cada equipo con un cursor y comparamos su tamaño con los límites del evento.
-- Parámetros: @Fecha = 2026-11-27.

EXEC dbo.usp_VerificarComposicionEquipos @Fecha = '20261127';
