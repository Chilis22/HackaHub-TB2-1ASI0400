# Plan de 10 consultas MongoDB · HackaHub TB2

InnovaCore · UPC · 1ASI0400 · Etapa 3B

Diseño de consultas para el [esquema aprobado](Propuesta_Arquitectura_MongoDB_TB2.md), con resultados esperados derivados de la [carga SQL v2](../08_Carga_Datos_SQL/Plan_Carga_Datos_TB2.md). Los scripts definitivos quedan para después de construir y cargar el modelo. El corte reproducible es el 27 de noviembre de 2026 en `America/Lima`. Las ventanas sobre días civiles usan cadenas ISO, y los límites aplicados a BSON Date se convierten a UTC desde esa zona.

## Grupo 1 · Filtros y proyecciones

| N.º | Pregunta | Operación prevista | Resultado de control |
| ---: | --- | --- | --- |
| 1 | ¿Qué eventos aceptaban inscripciones al corte? | Filtrar `hackathons` por estado «Inscripciones abiertas» y por intervalo civil inclusivo de `inscripcion.inicio/fin`. Proyectar nombre, inscripción y fechas del evento. | Energía Circular 2026, con actividades en diciembre. |
| 2 | ¿Cuáles son las revisiones pendientes o en curso? | Filtrar `evaluaciones` por `evaluacion.estado` y proyectar `proyectoId`, fase, jurado y fecha de asignación. Dejar diferenciada una futura asignación sin subdocumento. | Dos evaluaciones de la fase de demostración de Ruta Incluyente, una pendiente y otra en curso. |

## Grupo 2 · Arreglos y subdocumentos

| N.º | Pregunta | Operación prevista | Resultado de control |
| ---: | --- | --- | --- |
| 3 | ¿Qué fases tienen un requisito obligatorio y actualizable? | Usar `$elemMatch` para que ambas condiciones correspondan al mismo requisito, dentro de la misma fase. Proyectar las fases coincidentes con `$filter`. | Una fase de prototipo por evento, tres en total. |
| 4 | ¿Qué grupos conservan versiones sustituidas? | Desplegar `entregas`, filtrar grupos con más de una versión y proyectar el número máximo y las versiones previas con sus recursos. | Pulso Hídrico y Ruta Incluyente, prototipo v1 sustituida y v2 validada en ambos. |

## Grupo 3 · Cobertura y excepciones

| N.º | Pregunta | Operación prevista | Resultado de control |
| ---: | --- | --- | --- |
| 5 | ¿Qué entregas obligatorias aún faltan en la demostración de Ciudades Accesibles? | Partir de `proyectos`, unir a `hackathons` por `hackathonId → _id` y filtrar la fase. Usar diferencia de conjuntos entre requisitos obligatorios y grupos que ya tienen una versión. | Falta la evidencia técnica de Señal Clara. El anexo opcional no entra en el resultado. |
| 6 | ¿Qué versiones tardías fueron autorizadas? | Desplegar grupos y versiones de `proyectos`. Resolver fase, requisito y autorizador desde el evento. Comparar `fechaHoraEntrega` con `fechaLimite` y proyectar el motivo, el rol y la fecha de autorización. | Una versión de Mapa de Cuenca, demostración, autorizada por un organizador. |

## Grupo 4 · Agregación y agrupación

| N.º | Pregunta | Operación prevista | Resultado de control |
| ---: | --- | --- | --- |
| 7 | ¿Cómo se distribuyen las evaluaciones y calificaciones por estado? | En `evaluaciones`, proyectar el tamaño del arreglo de calificaciones y agrupar por `evaluacion.estado`, contando evaluaciones y sumando calificaciones. | Finalizadas 12 y 24, en curso 1 y 1, pendientes 1 y 0. |
| 8 | ¿Qué tipo de cambios se registró en el historial? | Desplegar `evaluacion.historial`, agrupar por `tipoCambio` y contar, con fecha y responsable disponibles para el detalle. | Cuatro ajustes y tres cierres. |

## Grupo 5 · Referencias y resultados

| N.º | Pregunta | Operación prevista | Resultado de control |
| ---: | --- | --- | --- |
| 9 | ¿Cuántas asignaciones tiene cada jurado por evento y fase? | Unir `evaluaciones` al evento, resolver el jurado por `juradoParticipacionSql` y la fase por `faseSql`, y agrupar por evento, fase y participación. Mantener grupos por evento aunque una persona participe en varios. | 14 asignaciones en total, 8 de prototipo y 6 de demostración. Si se inicia desde el padrón, se puede incluir el jurado sin asignaciones de Energía Circular con cero. |
| 10 | ¿Coincide cada resultado por proyecto y fase con sus evaluaciones finalizadas? | Emparejar las calificaciones con los criterios de `rubricaAplicada`. Calcular en decimal la suma de puntaje × peso / 100 por evaluación y su promedio por `proyectoId` y `faseSql`. Unir a `proyectos` y comparar con el resultado almacenado a cuatro decimales. Auditar también resultados sin evaluaciones correspondientes y grupos finalizados sin resultado. | Seis coincidencias con dos jurados cada una. Cinco resultados publicados y uno consolidado sin publicar. La evaluación parcial no aporta al recálculo. |

Los cálculos de evaluación usan el snapshot y la fase de la asignación. El modelo carece de un vínculo a una versión de entrega, por lo que las consultas conservan ambos historiales en su propio contexto. Las uniones entre raíces usan `$lookup`. Los elementos embebidos se resuelven después por sus claves contextuales. Si se despliegan dos arreglos, la agrupación debe evitar productos cartesianos. [Documentación de $lookup para MongoDB 8.0](https://www.mongodb.com/docs/v8.0/reference/operator/aggregation/lookup/).
