# Catálogo de consultas SQL Server

El escenario tiene como fecha de corte el 27 de noviembre de 2026. Ejecutamos cada consulta por separado en **HackaHub_TB2_Consultas_Academicas**. La [guía de ejecución](Guia_Ejecucion.md) explica cómo preparar la base e instalar los objetos.

## Gestión de hackatones

| Consulta | Propósito | Archivo | Dependencia |
|---|---|---|---|
| SQL-01 · Inscripciones abiertas | Queremos saber qué hackathons reciben inscripciones en la fecha elegida. | [SQL](../01_Gestion_Hackathons/SQL-01_Inscripciones_Abiertas.sql) | Tablas del esquema |
| SQL-02 · Participaciones por rol | Contamos las participaciones por evento y rol para distinguir las registradas de las activas. | [SQL](../01_Gestion_Hackathons/SQL-02_Participaciones_por_Rol.sql) | Tablas del esquema |
| SQL-03 · Eventos con participación mínima | Buscamos eventos que alcancen el mínimo de participantes activos y contamos sus proyectos. | [SQL](../01_Gestion_Hackathons/SQL-03_Participacion_Minima.sql) | [dbo.usp_ReporteParticipacionEventos](../06_Complementos/SQL-03_usp_ReporteParticipacionEventos.sql) |

## Equipos y proyectos

| Consulta | Propósito | Archivo | Dependencia |
|---|---|---|---|
| SQL-04 · Integrantes de equipos | Mostramos quiénes integran cada equipo y qué proyecto presentan. | [SQL](../02_Equipos_Proyectos/SQL-04_Integrantes_de_Equipos.sql) | Tablas del esquema |
| SQL-05 · Capacidad disponible | Buscamos equipos que todavía tienen plazas y comprobamos su tamaño. | [SQL](../02_Equipos_Proyectos/SQL-05_Capacidad_Disponible.sql) | Tablas del esquema |
| SQL-06 · Composición de equipos con cursor | Revisamos cada equipo con un cursor y comparamos su tamaño con los límites del evento. | [SQL](../02_Equipos_Proyectos/SQL-06_Composicion_con_Cursor.sql) | [dbo.usp_VerificarComposicionEquipos](../06_Complementos/SQL-06_usp_VerificarComposicionEquipos.sql) |

## Entregas

| Consulta | Propósito | Archivo | Dependencia |
|---|---|---|---|
| SQL-07 · Historial de versiones | Mostramos todas las versiones de una entrega e identificamos la más reciente por requisito. | [SQL](../03_Entregas/SQL-07_Historial_de_Versiones.sql) | Tablas del esquema |
| SQL-08 · Requisitos obligatorios pendientes | Buscamos entregas obligatorias que faltan y distinguimos si el plazo ya venció. | [SQL](../03_Entregas/SQL-08_Requisitos_Pendientes.sql) | Tablas del esquema |
| SQL-09 · Entregas tardías | Revisamos qué entregas superaron su plazo y si tenían una excepción autorizada. | [SQL](../03_Entregas/SQL-09_Entregas_Tardias.sql) | [dbo.usp_ReporteEntregasTardias](../06_Complementos/SQL-09_usp_ReporteEntregasTardias.sql) |

## Evaluaciones

| Consulta | Propósito | Archivo | Dependencia |
|---|---|---|---|
| SQL-10 · Asignaciones por jurado | Contamos cuántas asignaciones tiene cada jurado por evento y fase. | [SQL](../04_Evaluaciones/SQL-10_Asignaciones_por_Jurado.sql) | Tablas del esquema |
| SQL-11 · Evaluaciones pendientes y en curso | Identificamos las evaluaciones que aún requieren atención del jurado. | [SQL](../04_Evaluaciones/SQL-11_Evaluaciones_Pendientes.sql) | Tablas del esquema |
| SQL-12 · Cálculo ponderado por evaluación | Calculamos el puntaje de una evaluación completa de Pulso Hídrico. | [SQL](../04_Evaluaciones/SQL-12_Calculo_Ponderado.sql) | [dbo.fn_CalcularPuntajeEvaluacion](../06_Complementos/SQL-12_fn_CalcularPuntajeEvaluacion.sql) |

## Resultados

| Consulta | Propósito | Archivo | Dependencia |
|---|---|---|---|
| SQL-13 · Clasificación interna de proyectos | Ordenamos los proyectos por puntaje dentro de cada evento y fase. | [SQL](../05_Resultados/SQL-13_Clasificacion_Interna.sql) | Tablas del esquema |
| SQL-14 · Historial de cambios | Consultamos los ajustes y cierres registrados en el historial de evaluaciones. | [SQL](../05_Resultados/SQL-14_Historial_de_Cambios.sql) | Tablas del esquema |
| SQL-15 · Auditoría de resultados consolidados | Comparamos los resultados consolidados con el promedio de las evaluaciones finalizadas. | [SQL](../05_Resultados/SQL-15_Auditoria_de_Resultados.sql) | [dbo.usp_AuditarResultadosConsolidados](../06_Complementos/SQL-15_usp_AuditarResultadosConsolidados.sql) y [función de SQL-12](../06_Complementos/SQL-12_fn_CalcularPuntajeEvaluacion.sql) |

## Trigger de control

El [trigger académico](../06_Complementos/TRG-A_trg_ControlCalificaciones.sql) impide cambios efectivos de puntaje mediante UPDATE cuando la evaluación está cerrada o tiene un resultado asociado. SQL-14 consulta el historial existente. El trigger de control no genera ese historial automáticamente.
