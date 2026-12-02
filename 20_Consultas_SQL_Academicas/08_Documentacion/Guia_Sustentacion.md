# Guía de sustentación

Usar las respuestas para explicar decisiones del código con un ejemplo real, sin memorizarlas.

## SQL-01 · Inscripciones abiertas

Filtro el estado y luego compruebo que el día elegido esté dentro de la ventana de inscripción.

1. ¿Se incluyen el primer y último día de inscripción?
2. ¿Qué ocurre si el estado está cerrado pero la fecha cae dentro de la ventana?

**Práctica** · Cambiar @Fecha a 2026-12-21 y explicar por qué el evento desaparece.

## SQL-02 · Participaciones por rol

Agrupo por evento y rol. El total activo excluye la participación retirada, que sigue en el total registrado.

1. ¿Por qué 19 participaciones no equivalen a 19 personas?
2. ¿Qué aporta CASE dentro de SUM?

**Práctica** · Limitar el reporte a Jurado y recalcular el total.

## SQL-03 · Eventos con participación mínima

El mínimo se aplica después de agrupar. Para mostrar proyectos, hago un conteo independiente para el evento de cada fila.

1. ¿Por qué HAVING se usa aquí en lugar de WHERE?
2. ¿Qué ventaja tiene contar proyectos en una subconsulta?

**Práctica** · Probar mínimos 0, 4 y 100 y comparar los conjuntos devueltos.

## SQL-04 · Integrantes de equipos

Parto del equipo y enlazo sus miembros con la participación y la persona. Un LEFT JOIN deja visible al equipo cuando todavía no tiene proyecto.

1. ¿Qué filas perderíamos con INNER JOIN a PROYECTO?
2. ¿Por qué se verifica que la participación pertenece al evento?

**Práctica** · Ordenar por apellido dentro de cada equipo.

## SQL-05 · Capacidad disponible

Calculo primero la cantidad vigente de cada equipo. Luego comparo ese número con los límites y resto al máximo para obtener las plazas.

1. ¿Por qué COUNT recibe idMiembroEquipo y no el asterisco?
2. ¿Por qué se calcula el comienzo del día siguiente?

**Práctica** · Probar 2026-11-17 y revisar el efecto en los equipos de diciembre.

## SQL-06 · Composición de equipos con cursor

Primero fijo el corte. Abro el cursor, leo un equipo a la vez, cuento sus miembros y guardo su condición. Al terminar cierro y libero el cursor y muestro el reporte.

1. ¿Qué ocurrió cuando el cursor se declaró antes de calcular @FinDia?
2. ¿En qué se diferencian CLOSE y DEALLOCATE?

**Práctica** · Probar 1900-01-01 (sin equipos) y luego 2026-11-26.

## SQL-07 · Historial de versiones

Para cada versión comparo su número con el máximo de su grupo. La versión anterior permanece visible.

1. ¿Qué se mezclaría si se quitara el requisito de la subconsulta?
2. ¿Por qué la marca de última no es un filtro?

**Práctica** · Ordenar las versiones de cada grupo de mayor a menor.

## SQL-08 · Requisitos obligatorios pendientes

Busco los requisitos obligatorios de la fase y conservo aquellos sin ninguna versión entregada al corte.

1. ¿Por qué no basta con comparar fechaLimite?
2. ¿Cómo se evita exigir a un proyecto requisitos de otro evento?

**Práctica** · Cambiar el corte al 30 de noviembre y revisar el rótulo del plazo.

## SQL-09 · Entregas tardías

Comparo fecha real y plazo. Luego busco si la participación del autorizador corresponde a un organizador de ese evento.

1. ¿Por qué no se usa INNER JOIN para el autorizador?
2. ¿Qué se espera cuando se da un ID de evento inexistente?

**Práctica** · Limitar la ventana a diciembre y comprobar que no hay filas.

## SQL-10 · Asignaciones por jurado

Cuento asignaciones por participación y fase. Así no mezclo al jurado que participa en dos hackathons.

1. ¿Qué cambiaría si agrupáramos solo por nombres y apellidos?
2. ¿Por qué un jurado sin asignaciones no aparece?

**Práctica** · Filtrar Prototipo y comprobar el subtotal de ocho.

## SQL-11 · Evaluaciones pendientes y en curso

Empiezo por las asignaciones y busco si ya tienen evaluación. Distingo los estados abiertos de una evaluación que todavía no se creó.

1. ¿Por qué un INNER JOIN ocultaría un caso útil?
2. ¿Por qué Pendiente no es lo mismo que Sin evaluación?

**Práctica** · Conservar solo En curso y observar la diferencia.

## SQL-12 · Cálculo ponderado por evaluación

Invocamos la función con el ID 1. Multiplicamos cada nota por su porcentaje y sumamos: 81 × 0,60 + 76 × 0,40 = 79. La función devuelve un número cuando todos los criterios válidos están presentes y los pesos suman cien. En la regresión comprobamos también el otro caso completo y los casos parcial e inexistente.

1. ¿Qué error produce dividir pesos con aritmética entera?
2. ¿Por qué una evaluación parcial devuelve NULL en lugar de cero?

**Práctica** · Usar el ID real de otra evaluación completa y calcular el resultado a mano.

## SQL-13 · Clasificación interna de proyectos

Cuento los valores de puntaje superiores, no los proyectos superiores. Así dos proyectos empatados ocupan la misma posición.

1. ¿Qué ocurriría si se quitara DISTINCT del conteo?
2. ¿Por qué se muestra un consolidado aún no publicado?

**Práctica** · Añadir un filtro de salida para mostrar solo publicados y explicar si la clasificación sigue siendo interna.

## SQL-14 · Historial de cambios

Parto de los cambios registrados. La fila sigue apareciendo aunque sea un cierre sin criterio.

1. ¿Qué registros se perderían con INNER JOIN a CRITERIO?
2. ¿Qué columnas muestran la modificación exacta?

**Práctica** · Filtrar solamente los cierres.

## SQL-15 · Auditoría de resultados consolidados

Promedio los puntajes de las finalizadas por fase. Si falta alguna calificación, aviso que el promedio del grupo no es válido. La unión completa también descubre resultados o grupos sin pareja.

1. ¿Qué diferencia hay entre COUNT(*) y COUNT(puntaje)?
2. ¿Por qué una unión interna ocultaría inconsistencias?

**Práctica** · Cambiar el orden del reporte para mostrar primero los grupos con diferencias.

## Trigger académico · Control de calificaciones

DELETED representa los valores anteriores e INSERTED los nuevos. Se unen por la PK, se comparan puntajes y se revisa la evaluación y su resultado. Si alguna fila incumple la regla, se revierte la transacción y se devuelve un error. La regla se aplica al cambio efectivo de puntaje mediante UPDATE. El historial existente se consulta con SQL-14. Este trigger de control no genera historial ni autentica al responsable.

1. ¿Por qué se comparan ambas versiones de cada fila en lugar de preguntar solamente si la columna apareció en SET?
2. ¿Qué ocurre con la fila válida si la misma sentencia también actualiza otra fila bloqueada?

**Práctica** · Contrastar en la copia aislada una asignación en curso sin resultado y una cerrada, con los scripts preparados.
