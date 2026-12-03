# Catálogo de consultas

Cuando una consulta usa un corte académico, corresponde al 27 de noviembre de 2026.

| Código y título | Motor | Propósito | Script |
| --- | --- | --- | --- |
| SQL-01 · Inscripciones abiertas | SQL Server | Queremos saber qué hackathons reciben inscripciones en la fecha elegida. | [SQL](../01_SQL_Server/04_Consultas/01_Gestion_Hackathons/SQL-01_Inscripciones_Abiertas.sql) |
| SQL-02 · Participaciones por rol | SQL Server | Contamos las participaciones por evento y rol para distinguir las registradas de las activas. | [SQL](../01_SQL_Server/04_Consultas/01_Gestion_Hackathons/SQL-02_Participaciones_por_Rol.sql) |
| SQL-03 · Eventos con participación mínima | SQL Server | Buscamos eventos que alcancen el mínimo de participantes activos y contamos sus proyectos. | [SQL](../01_SQL_Server/04_Consultas/01_Gestion_Hackathons/SQL-03_Participacion_Minima.sql) |
| SQL-04 · Integrantes de equipos | SQL Server | Mostramos quiénes integran cada equipo y qué proyecto presentan. | [SQL](../01_SQL_Server/04_Consultas/02_Equipos_Proyectos/SQL-04_Integrantes_de_Equipos.sql) |
| SQL-05 · Capacidad disponible | SQL Server | Buscamos equipos que todavía tienen plazas y comprobamos su tamaño. | [SQL](../01_SQL_Server/04_Consultas/02_Equipos_Proyectos/SQL-05_Capacidad_Disponible.sql) |
| SQL-06 · Composición de equipos con cursor | SQL Server | Revisamos cada equipo con un cursor y comparamos su tamaño con los límites del evento. | [SQL](../01_SQL_Server/04_Consultas/02_Equipos_Proyectos/SQL-06_Composicion_con_Cursor.sql) |
| SQL-07 · Historial de versiones | SQL Server | Mostramos todas las versiones de una entrega e identificamos la más reciente por requisito. | [SQL](../01_SQL_Server/04_Consultas/03_Entregas/SQL-07_Historial_de_Versiones.sql) |
| SQL-08 · Requisitos obligatorios pendientes | SQL Server | Buscamos entregas obligatorias que faltan y distinguimos si el plazo ya venció. | [SQL](../01_SQL_Server/04_Consultas/03_Entregas/SQL-08_Requisitos_Pendientes.sql) |
| SQL-09 · Entregas tardías | SQL Server | Revisamos qué entregas superaron su plazo y si tenían una excepción autorizada. | [SQL](../01_SQL_Server/04_Consultas/03_Entregas/SQL-09_Entregas_Tardias.sql) |
| SQL-10 · Asignaciones por jurado | SQL Server | Contamos cuántas asignaciones tiene cada jurado por evento y fase. | [SQL](../01_SQL_Server/04_Consultas/04_Evaluaciones/SQL-10_Asignaciones_por_Jurado.sql) |
| SQL-11 · Evaluaciones pendientes y en curso | SQL Server | Identificamos las evaluaciones que aún requieren atención del jurado. | [SQL](../01_SQL_Server/04_Consultas/04_Evaluaciones/SQL-11_Evaluaciones_Pendientes.sql) |
| SQL-12 · Cálculo ponderado por evaluación | SQL Server | Calculamos el puntaje de una evaluación completa de Pulso Hídrico. | [SQL](../01_SQL_Server/04_Consultas/04_Evaluaciones/SQL-12_Calculo_Ponderado.sql) |
| SQL-13 · Clasificación interna de proyectos | SQL Server | Ordenamos los proyectos por puntaje dentro de cada evento y fase. | [SQL](../01_SQL_Server/04_Consultas/05_Resultados/SQL-13_Clasificacion_Interna.sql) |
| SQL-14 · Historial de cambios | SQL Server | Consultamos los ajustes y cierres registrados en el historial de evaluaciones. | [SQL](../01_SQL_Server/04_Consultas/05_Resultados/SQL-14_Historial_de_Cambios.sql) |
| SQL-15 · Auditoría de resultados consolidados | SQL Server | Comparamos los resultados consolidados con el promedio de las evaluaciones finalizadas. | [SQL](../01_SQL_Server/04_Consultas/05_Resultados/SQL-15_Auditoria_de_Resultados.sql) |
| MQL-01 · Hackathons con inscripciones abiertas | MongoDB | Identificar eventos que aceptaban inscripciones al corte. | [TXT](../02_MongoDB/03_Consultas/MQL-01_Inscripciones_Abiertas.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-01_Inscripciones_Abiertas.js) |
| MQL-02 · Evaluaciones pendientes y en curso | MongoDB | Identificar evaluaciones que requieren atención. | [TXT](../02_MongoDB/03_Consultas/MQL-02_Evaluaciones_Abiertas.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-02_Evaluaciones_Abiertas.js) |
| MQL-03 · Requisitos obligatorios actualizables | MongoDB | Localizar requisitos obligatorios que aceptan nuevas versiones. | [TXT](../02_MongoDB/03_Consultas/MQL-03_Requisitos_Actualizables.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-03_Requisitos_Actualizables.js) |
| MQL-04 · Entregas con versiones sustituidas | MongoDB | Recuperar las versiones anteriores marcadas como sustituidas. | [TXT](../02_MongoDB/03_Consultas/MQL-04_Versiones_Sustituidas.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-04_Versiones_Sustituidas.js) |
| MQL-05 · Proyectos y sus hackathons | MongoDB | Mostrar el evento al que pertenece cada proyecto. | [TXT](../02_MongoDB/03_Consultas/MQL-05_Proyectos_Hackathons.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-05_Proyectos_Hackathons.js) |
| MQL-06 · Entregas con excepciones autorizadas | MongoDB | Identificar versiones con una excepción registrada. | [TXT](../02_MongoDB/03_Consultas/MQL-06_Excepciones_Autorizadas.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-06_Excepciones_Autorizadas.js) |
| MQL-07 · Cantidad de evaluaciones por estado | MongoDB | Resumir el avance de evaluación. | [TXT](../02_MongoDB/03_Consultas/MQL-07_Evaluaciones_Por_Estado.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-07_Evaluaciones_Por_Estado.js) |
| MQL-08 · Distribución de cambios históricos | MongoDB | Contabilizar las modificaciones por tipo. | [TXT](../02_MongoDB/03_Consultas/MQL-08_Tipos_Cambios_Historial.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-08_Tipos_Cambios_Historial.js) |
| MQL-09 · Asignaciones por jurado, evento y fase | MongoDB | Consultar la carga de trabajo asignada al jurado. | [TXT](../02_MongoDB/03_Consultas/MQL-09_Asignaciones_Por_Jurado.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-09_Asignaciones_Por_Jurado.js) |
| MQL-10 · Resultados consolidados por proyecto y fase | MongoDB | Mostrar los puntajes almacenados y su estado de publicación. | [TXT](../02_MongoDB/03_Consultas/MQL-10_Resultados_Consolidados.txt) · [JS](../02_MongoDB/04_Scripts_JS/02_Consultas/MQL-10_Resultados_Consolidados.js) |
