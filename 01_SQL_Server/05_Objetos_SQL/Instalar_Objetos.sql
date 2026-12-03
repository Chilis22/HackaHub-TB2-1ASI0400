-- Ejecutar con sqlcmd -b desde la carpeta 01_SQL_Server.
:ON ERROR EXIT
IF DB_NAME() COLLATE Latin1_General_100_BIN2 <> N'HackaHub_TB2_Consultas_Academicas'
    THROW 51500, N'Use exclusivamente la base académica aislada.', 1;
IF EXISTS (
    SELECT 1 FROM sys.triggers
    WHERE parent_id = OBJECT_ID(N'dbo.CALIFICACION_CRITERIO') AND name <> N'trg_ControlCalificaciones'
)
    THROW 51501, N'Hay otro trigger de calificaciones. Prepare una copia de la fuente sin el trigger técnico.', 1;
IF EXISTS (
    SELECT 1 FROM sys.objects WHERE schema_id=SCHEMA_ID(N'dbo') AND name IN (
        N'fn_CalcularPuntajeEvaluacion', N'usp_ReporteParticipacionEventos',
        N'usp_VerificarComposicionEquipos', N'usp_ReporteEntregasTardias',
        N'usp_AuditarResultadosConsolidados', N'trg_ControlCalificaciones'
    )
)
    THROW 51502, N'Ya existen objetos académicos. Revise el estado de instalación.', 1;
GO

:r 05_Objetos_SQL/SQL-12_fn_CalcularPuntajeEvaluacion.sql
GO
:r 05_Objetos_SQL/SQL-03_usp_ReporteParticipacionEventos.sql
GO
:r 05_Objetos_SQL/SQL-06_usp_VerificarComposicionEquipos.sql
GO
:r 05_Objetos_SQL/SQL-09_usp_ReporteEntregasTardias.sql
GO
:r 05_Objetos_SQL/SQL-15_usp_AuditarResultadosConsolidados.sql
GO
:r 05_Objetos_SQL/TRG-A_trg_ControlCalificaciones.sql
GO
