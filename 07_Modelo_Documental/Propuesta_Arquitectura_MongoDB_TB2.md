# Propuesta de arquitectura MongoDB · HackaHub TB2

InnovaCore · UPC · 1ASI0400 · Etapa 3B · 28 de noviembre de 2026

**Arquitectura aprobada para el lote académico.** Se mantienen tres colecciones orientadas a la lectura del evento, el expediente del proyecto y el trabajo del jurado. El alcance es la réplica académica del corte aprobado, con SQL Server como fuente del lote. La propuesta de crecimiento posterior requiere revisión antes de convertirla en un servicio operativo.

## Fuentes y discrepancias

- El [DDL C1–C4](../03_SQL_Candidato/HackaHub_TB2_Candidato_Correcciones1a4.sql) gobierna atributos, nulabilidad y restricciones. Los [ERD lógico](../06_Modelos_ERD/HackaHub_TB2_Modelo_Logico_Correccion3.erd.json) y [físico](../06_Modelos_ERD/HackaHub_TB2_Modelo_Fisico_Correccion3.erd.json) registran 18 tablas, 127 atributos y 29 relaciones cada uno. Los CHECK se toman del DDL, incluida la regla C4, porque el formato ERD no los representa.
- El [DML v2](../08_Carga_Datos_SQL/HackaHub_TB2_Carga_Datos_Candidato.sql), su [plan](../08_Carga_Datos_SQL/Plan_Carga_Datos_TB2.md) y el [resumen validado](../08_Carga_Datos_SQL/Resumen_Validacion_Carga_SQL.md) documentan los 187 registros. El estado «pendiente» del plan corresponde al diseño previo. La evidencia 2B confirma ejecución y aprobación. Energía Circular conserva inscripciones y registros de equipo en noviembre y actividades programadas en diciembre.
- [Hackolade v0.1](HackaHub_TB2_Modelo_Documental_v0.1.hck.json) declara MongoDB v8.x y versión de aplicación 9.0.2, con cero colecciones y relaciones. El archivo permanece como punto de partida. Esta revisión usó artefactos y evidencias existentes.

## Convenciones de esquema

Cada campo listado es obligatorio, salvo los indicados con `?`. `obj` es un subdocumento y `[]` representa un arreglo obligatorio, vacío cuando no hay hijos y permitido por la regla correspondiente. Los opcionales provenientes de SQL NULL se omiten. No se usan arreglos nulos ni se crean filas artificiales para cubrir ausencias. Todos los `*Sql` y campos de orden o versión son BSON `int` positivos. Cada `_id` y las referencias a documentos raíz son BSON `objectId`. Los identificadores anidados son SQL INT porque el lote tiene un solo origen, y se resuelven mediante evento, fase, requisito o rúbrica según corresponda. Con varios orígenes habría que incorporar su identificador a las claves de reconciliación.

Los campos de fecha, excepto los cuatro días civiles de `hackathons`, son BSON `date`. El SQL `DATE` se conserva como texto ISO `AAAA-MM-DD` para mantener el día civil. Los `DATETIME2(0)` carecen de zona. Para el lote académico se aprobó interpretar esos valores como horas civiles de `America/Lima` y convertirlos a instantes UTC antes de crear BSON Date. Esta es una convención de transformación; la zona no estaba almacenada en SQL Server. Se conservan los segundos y la hora local se recupera al presentar. Por ejemplo, `2026-11-18 09:00:00` pasa a `2026-11-18T14:00:00Z`. Los booleanos son BSON `bool`. `decimal` significa BSON Decimal128 construido a partir de texto decimal exacto, con 2 decimales para ponderaciones, rangos y calificaciones y 4 para resultados consolidados. La validación comprueba valores finitos, precisión y escala de SQL. Los textos usan `string` Unicode y longitudes compatibles con el [mapa](Mapa_Relacional_Documental_TB2.md) y el DDL. Para equivalencia exacta de `NVARCHAR(n)` se valida también la longitud en unidades UTF-16. [Tipos BSON en MongoDB 8.0](https://www.mongodb.com/docs/v8.0/reference/bson-types/).

`versionEsquema:int` empieza en 1 en las tres raíces y permite distinguir revisiones de estructura. El número de versión de una entrega y la revisión de una rúbrica registran cambios de negocio independientes. `revision:int` de rúbrica empieza en 1 como versión documental del lote, no como dato histórico de SQL.

## Colección hackathons

Un documento por evento. Contiene el catálogo que se consulta al mostrar el calendario, requisitos y criterios. No incorpora proyectos ni evaluaciones. Incluye un padrón acotado para este lote. Permite resolver integrantes, jurados y autorizadores aunque no tengan una evaluación, y conserva la participación retirada sin añadirla a ningún equipo.

| Ruta | Campos y tipos |
| --- | --- |
| Raíz | `_id:objectId`, `hackathonSql:int`, `versionEsquema:int`, `nombre:string`, `descripcion:string`, `estado:string`, `fechaInicio:string`, `fechaFin:string`, `fechaRegistro:date` |
| `inscripcion:obj` | `inicio:string`, `fin:string` |
| `configEquipo:obj` | `minimo:int`, `maximo:int` |
| `retos[]` | `retoSql:int`, `nombre:string`, `descripcion:string`, `estado:string` |
| `fases[]` | `faseSql:int`, `nombre:string`, `descripcion?:string`, `orden:int`, `fechaInicio:date`, `fechaFin:date`, `estado:string`, `requisitos:array`, `rubricas:array` |
| `fases[].requisitos[]` | `requisitoSql:int`, `titulo:string`, `descripcion:string`, `fechaLimite:date`, `obligatorio:bool`, `permiteActualizacion:bool`, `estado:string` |
| `fases[].rubricas[]` | `rubricaSql:int`, `revision:int`, `retoSql?:int`, `nombre:string`, `descripcion?:string`, `fechaCreacion:date`, `estado:string`, `criterios:array` |
| `fases[].rubricas[].criterios[]` | `criterioSql:int`, `nombre:string`, `descripcion?:string`, `ponderacion:decimal`, `puntajeMinimo:decimal`, `puntajeMaximo:decimal`, `orden:int` |
| `participaciones[]` | `participacionSql:int`, `personaSql:int`, `nombres:string`, `apellidos:string`, `tipoRol:string`, `estado:string`, `fechaRegistro:date` |

El catálogo de rúbricas conserva una entrada por rúbrica SQL en la carga. Una edición futura incrementaría la revisión del catálogo vigente, y las evaluaciones conservarían la revisión aplicada aunque esta ya no sea la vigente. Si el negocio requiere consultar todas las revisiones del catálogo, ese archivo histórico necesita un diseño aparte. Nombres y apellidos se copian solo en el padrón. Se excluyen correo, institución y fecha de alta de la persona del alcance documental.

## Colección proyectos

Un documento por proyecto, con equipo, expediente de entregas y resultados leídos juntos. La relación 1:1 del lote permite incorporar el equipo. El proyecto referencia la hackathon por ObjectId y el reto dentro de ella por `retoSql`. El catálogo de requisitos vive en la hackathon. Cada grupo de entregas corresponde a una combinación proyecto–requisito presente en SQL. La falta de una entrega se obtiene comparando el catálogo aplicable con los grupos existentes.

| Ruta | Campos y tipos |
| --- | --- |
| Raíz | `_id:objectId`, `proyectoSql:int`, `versionEsquema:int`, `hackathonId:objectId`, `retoSql:int`, `nombre:string`, `descripcion:string`, `fechaRegistro:date`, `estado:string` |
| `equipo:obj` | `equipoSql:int`, `nombre:string`, `fechaCreacion:date`, `estado:string`, `integrantes:array` |
| `equipo.integrantes[]` | `miembroSql:int`, `participacionSql:int`, `rolEquipo?:string`, `fechaIngreso:date`, `fechaSalida?:date` |
| `entregas[]` | `faseSql:int`, `requisitoSql:int`, `versiones:array` con al menos una versión |
| `entregas[].versiones[]` | `entregaSql:int`, `numeroVersion:int`, `fechaHoraEntrega:date`, `estado:string`, `excepcion?:obj`, `recursos:array` |
| `entregas[].versiones[].excepcion` | `motivo:string`, `autorizadoPorParticipacionSql:int`, `fechaAutorizacion:date` |
| `entregas[].versiones[].recursos[]` | `recursoSql:int`, `nombre:string`, `tipoRecurso:string`, `ubicacion:string`, `descripcion?:string`, `fechaRegistro:date` |
| `resultados[]` | `resultadoSql:int`, `faseSql:int`, `puntajeConsolidado:decimal`, `fechaConsolidacion:date`, `fechaPublicacion?:date`, `estado:string` |

La identidad de una versión es `proyectoSql + requisitoSql + numeroVersion` y `entregaSql` conserva la correspondencia con SQL. La última se determina por el número máximo, independiente de la posición del arreglo. Los cambios de estado, como «Sustituida», no eliminan el contenido ni los recursos de versiones anteriores. Los recursos son metadatos y enlaces, sin archivos incrustados. Los resultados por fase conservan el valor y momento publicados o consolidados. Un recálculo independiente compara el dato almacenado sin sobrescribirlo.

## Colección evaluaciones

Un documento por asignación de jurado, con evaluación opcional. Esta granularidad preserva asignaciones futuras sin fila de evaluación y distingue ese caso de una evaluación registrada como «Pendiente». El documento usa un `proyectoId` y un `hackathonId`. Este último facilita el filtro por evento y debe coincidir con el del proyecto. `faseSql` y `juradoParticipacionSql` apuntan a elementos de esa hackathon.

| Ruta | Campos y tipos |
| --- | --- |
| Raíz | `_id:objectId`, `asignacionSql:int`, `versionEsquema:int`, `proyectoId:objectId`, `hackathonId:objectId`, `faseSql:int`, `juradoParticipacionSql:int`, `fechaAsignacion:date` |
| `rubricaAplicada:obj` | `rubricaSql:int`, `revision:int`, `retoSql?:int`, `nombre:string`, `criterios:array` |
| `rubricaAplicada.criterios[]` | `criterioSql:int`, `nombre:string`, `descripcion?:string`, `orden:int`, `ponderacion:decimal`, `puntajeMinimo:decimal`, `puntajeMaximo:decimal` |
| `evaluacion?:obj` | `evaluacionSql:int`, `estado:string`, `fechaInicio?:date`, `fechaFinalizacion?:date`, `comentarioGeneral?:string`, `calificaciones:array`, `historial:array` |
| `evaluacion.calificaciones[]` | `calificacionSql:int`, `criterioSql:int`, `puntaje:decimal`, `observacion?:string` |
| `evaluacion.historial[]` | `historialSql:int`, `criterioSql?:int`, `responsableParticipacionSql:int`, `tipoCambio:string`, `campoModificado:string`, `valorAnterior?:string`, `valorNuevo?:string`, `fechaCambio:date`, `motivoCambio?:string` |

La instantánea se toma al asignar en futuras escrituras. Para el lote se deriva del catálogo SQL aprobado, que carece de revisiones históricas explícitas. Por ello identifica la rúbrica reconstruida del corte y no acredita qué versión existía en fechas anteriores si hubiera habido ediciones. Los criterios aplicados son inmutables. Puntuaciones e historial comparten `criterioSql` con la instantánea. Se ordena el historial por fecha y, ante empate, por `historialSql` en el lote. SQL tampoco enlaza una evaluación a un `idEntrega`. Se puede resolver su proyecto y fase, pero no atribuir una versión específica a un jurado sin una relación nueva y evidencia del negocio.

## Patrones y límites

- **Embedding.** Fases, requisitos, rúbricas y criterios se leen como catálogo. Miembros, versiones, recursos y resultados se leen como expediente. Historial y calificaciones se leen dentro de la evaluación. Las actualizaciones de hijos de una misma raíz pueden ser atómicas, como agregar una versión y marcar la anterior como sustituida, o guardar una calificación y su historial. [Modelado con embedding y referencias](https://www.mongodb.com/docs/v8.0/data-modeling/best-practices/).
- **Referencing.** Los proyectos y las evaluaciones tienen ciclos propios y actualizaciones independientes. Las referencias de raíz permiten consultar por jurado o proyecto sin leer toda la hackathon. La existencia, correspondencia y política de bajas se verifican mediante la aplicación o auditorías, con borrado restringido de referencias en uso.
- **Desnormalización selectiva.** `evaluaciones.hackathonId` es una copia del contexto del proyecto. La instantánea de rúbrica es la duplicación histórica deliberada. Las etiquetas de fase y reto se resuelven desde el catálogo y los datos de persona solo desde el padrón. Se preservan versiones y resultados sin duplicar versiones vigentes en campos adicionales.
- **Controles operativos preliminares.** Hasta 100 participaciones, 20 retos y 12 fases por evento. Hasta 20 requisitos y 10 rúbricas por fase, 20 criterios por rúbrica, 12 filas históricas de integrantes por equipo, 50 grupos de entrega por proyecto, 10 versiones por grupo, 10 recursos por versión, 12 resultados por proyecto y 100 cambios por evaluación. Para miembros activos rige también el mínimo y máximo del evento. Estos topes se miden antes de ampliar los arreglos. Incorporarlos como `maxItems` definitivo requiere justificar la capacidad con medidas del tamaño y del patrón de acceso, y aprobar ese cambio.
- **Tamaño y evolución.** Medir BSON real por colección y fijar un umbral operativo inicial de 8 MiB, inferior al límite de documento de 16 MiB. Los topes individuales no aseguran por sí solos el tamaño combinado. Ante el tope o el umbral, se impide ampliar el arreglo hasta aprobar un diseño de archivo paginado o colecciones separadas para padrón, versiones o historial. No se descarta historia. El padrón central es el primer candidato a separación si crece o concentra escrituras concurrentes. [Límite BSON](https://www.mongodb.com/docs/v8.0/core/document/) · [Arreglos sin límite](https://www.mongodb.com/docs/manual/data-modeling/design-antipatterns/unbounded-arrays/).

## Reglas de validación e índices propuestos

| Nivel | Qué valida |
| --- | --- |
| `$jsonSchema` por colección | `bsonType`, `required`, `properties`, `items`, `minItems` cuando lo exige el negocio, rangos básicos, longitud y patrón de cadenas. `enum` para tipoRol con los tres valores SQL. Los enums de estado requieren aprobar vocabulario completo. `additionalProperties:false` puede cerrar cada forma incluyendo `_id` en las raíces. Un objeto de excepción presente requiere sus tres campos. |
| Expresiones compatibles sobre el mismo documento | Cronología entre fechas disponibles en el propio documento, incluida la fecha de autorización frente a la entrega, coherencia de rangos, fecha de salida, días civiles válidos, estado y fechas de evaluación, estructura de versión, unicidad interna por clave y cálculo de pesos. Para C2, proyectar claves y comparar cardinalidad contra el conjunto de claves por padre. Cuidar comparación de texto equivalente a la intercalación SQL del lote, con claves normalizadas en el validador previo si corresponde. `uniqueItems` compara elementos completos. Un índice multikey único tampoco evita elementos repetidos dentro de un mismo documento. |
| Índices únicos entre documentos | `hackathons.hackathonSql`, `proyectos.proyectoSql`, `proyectos.equipo.equipoSql` y `evaluaciones.asignacionSql`. Índice único de contexto `(proyectoId, faseSql, juradoParticipacionSql)`. Índice único parcial de `evaluacion.evaluacionSql` solo donde exista el identificador válido. `_id` identifica cada raíz. Verificar en la reconciliación los IDs SQL de hijos y la unicidad que atraviese documentos, como nombre de equipo por evento. |
| Integridad entre colecciones mediante scripts o aplicación | Resolver ObjectId y relaciones anidadas con sus padres, comprobar que cada miembro sea participante del evento, que el reto pertenezca al evento y que el autorizador sea organizador del mismo evento y que el plazo y las actualizaciones correspondan al requisito del catálogo. Para C3, comprobar la misma fase y la compatibilidad de reto opcional; verificar la instantánea al crearla. Para calificar, resolver criterio dentro de la rúbrica aplicada, validar rango, fechas y cobertura al cerrar. Revisar responsables, pesos, permisos de actualización y cálculo decimal de resultados. |
| Reconciliación con SQL | Conciliar las PK reales, los 187 registros fuente, las rutas canónicas, 29 relaciones de integridad y los seis resultados recalculados. Verificar fechas civiles, conversión a UTC, decimales, omisión de NULL y proyección de personas. La unicidad global de correo y los atributos de perfil excluidos permanecen en SQL. |

En MongoDB 8.x, `$jsonSchema` usa un subconjunto de JSON Schema con `bsonType`. Su definición operativa deberá expandir estructuras reutilizadas y excluir `$ref`, `$schema`, `format`, `definitions`, `default` y el tipo JSON Schema `integer`. Para fecha civil, el patrón ISO solo verifica la forma y la aplicación comprueba el calendario. La generación de valores predeterminados corresponde al escritor. Probar en una etapa autorizada con `validationLevel:strict` y `validationAction:error`, incluyendo casos negativos C1–C4 y controles entre colecciones. [Referencia de $jsonSchema v8.0](https://www.mongodb.com/docs/v8.0/reference/operator/query/jsonschema/) · [Validación con expresiones](https://www.mongodb.com/docs/manual/core/schema-validation/specify-query-expression-rules/) · [Unicidad multikey](https://www.mongodb.com/docs/manual/core/indexes/index-types/index-multikey/#unique-multikey-indexes).

Para consultas, revisar índices no únicos `hackathons(estado, inscripcion.inicio)`, `proyectos(hackathonId, estado)` y `evaluaciones(hackathonId, juradoParticipacionSql, evaluacion.estado)`. La unión de raíces usa sus `_id` indexados. Medir antes de indexar arreglos y evitar componer caminos de arreglos independientes en el mismo índice multikey.

## Lote académico aprobado

| Evento | Hackathons | Proyectos | Evaluaciones por asignación |
| --- | ---: | ---: | ---: |
| Laboratorio de Agua 2026 | 1 | 2 | 8 |
| Ciudades Accesibles 2026 | 1 | 2 | 6 |
| Energía Circular 2026 | 1 | 1 | 0 |
| **Total** | **3** | **5** | **14** |

Son **22 documentos raíz**. Los 14 documentos de asignación tienen evaluación en el lote SQL. Hay 12 finalizadas, una en curso y una pendiente. En proyectos se esperan siete grupos de entrega, nueve versiones, 16 recursos y seis resultados. El padrón contiene 19 participaciones para 18 personas de origen. [Mapa y reglas de conciliación](Mapa_Relacional_Documental_TB2.md).

Para una etapa autorizada, leer una instantánea consistente de la base de prueba, fijar el origen del lote, asignar o reutilizar los ObjectId mediante un mapa por tabla raíz y PK SQL, y ensamblar por dependencias. Cargar primero hackathons, luego proyectos y finalmente evaluaciones. Antes de publicar el lote, comparar claves y cardinalidades por tabla, verificar todos los enlaces, probar el caso tardío y las versiones, y recalcular los seis puntajes. Un reintento debe reutilizar el mapa y las claves de origen, nunca duplicar documentos. En esta etapa no se extrajeron ni transformaron filas.

## Compatibilidad con Hackolade Studio Community

La edición Community cuenta entidades y atributos hacia el límite de **50 objetos por modelo**. El inventario completo contiene 148 atributos con nombre y tres colecciones, un subtotal de 151 objetos antes de nodos técnicos de arreglo y relaciones. Con capacidad suficiente se recomienda representar el esquema completo. En Community se usará la vista conceptual resumida cuando el límite impida representar el detalle. Esta propuesta, el mapa y la [guía de modelado](Guia_Modelado_Hackolade_TB2.md) conservan el contrato completo. [Ediciones de Hackolade](https://hackolade.com/help/Editions.html) · [Comparación oficial](https://hackolade.com/editions.html).

Propuesta para una copia futura, con un presupuesto conservador:

| Colección | Atributos de primer nivel para la vista | Cantidad |
| --- | --- | ---: |
| `hackathons` | `_id`, `hackathonSql`, `versionEsquema`, `nombre`, `estado`, `inscripcion`, `retos`, `fases`, `participaciones` | 9 |
| `proyectos` | `_id`, `proyectoSql`, `versionEsquema`, `hackathonId`, `retoSql`, `nombre`, `equipo`, `entregas`, `resultados` | 9 |
| `evaluaciones` | `_id`, `asignacionSql`, `versionEsquema`, `proyectoId`, `hackathonId`, `faseSql`, `juradoParticipacionSql`, `rubricaAplicada`, `evaluacion` | 9 |

El subtotal es de 30 objetos incluidos los tres contenedores de colección, antes de nodos automáticos, hijos y relaciones. Representar los subdocumentos como estructuras resumidas con descripción que enlaza al contrato. Durante la construcción supervisada, comprobar la edición Community en la aplicación, agregar por bloques en una copia con el destino MongoDB v8.x y contar entidades, atributos visibles y atributos automáticos en el Object Browser y la vista jerárquica. Si la versión instalada muestra contador o indicador de límite, contrastarlo con el recuento. Usar un máximo de trabajo de 45, salvar y reabrir la copia en Community, y registrar el conteo y capacidad real con evidencia. Ante discrepancia, reducir atributos de la vista resumida y mantener el detalle en Markdown. No se comprobó la interfaz ni se abrió un modelo nuevo durante esta etapa. [Creación de modelos y Object Browser](https://hackolade.com/help/Createyourfirstdatamodel.html).

Quedan por comprobar durante la construcción supervisada el conteo real de Hackolade y la representación de tipos y relaciones en la edición disponible. Antes de implementar, medir el tamaño BSON, justificar cualquier límite que se convierta en validador y probar las reglas de integridad y reconciliación. La instantánea de rúbrica del lote sigue siendo una reconstrucción con el catálogo SQL aprobado; la aplicación no atribuirá al jurado una versión específica de entrega.
