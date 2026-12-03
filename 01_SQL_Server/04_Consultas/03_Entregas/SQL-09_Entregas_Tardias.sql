-- SQL-09 | Entregas tardías
-- Propósito: Revisamos qué entregas superaron su plazo y si tenían una excepción autorizada.
-- Parámetros: @IdHackathon, @Desde y @Hasta opcionales.

EXEC dbo.usp_ReporteEntregasTardias @IdHackathon = NULL, @Desde = NULL, @Hasta = NULL;
