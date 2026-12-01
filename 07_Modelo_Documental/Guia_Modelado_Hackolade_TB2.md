# Guía de modelado en Hackolade · HackaHub TB2

InnovaCore · UPC · 1ASI0400 · Etapa 3B

La arquitectura aprobada conserva `hackathons`, `proyectos` y `evaluaciones`, con 3, 5 y 14 documentos raíz previstos. Esta guía especifica la construcción supervisada del esquema. La configuración y las pruebas de interfaz quedan para esa sesión.

## Configuración y orden exacto

1. Comprobar en Studio la edición disponible y registrar la versión. La base del proyecto fue guardada con Studio 9.0.2 y declara el destino MongoDB v8.x. Elegir el nivel A si la edición disponible admite el inventario completo, o el nivel B si se usa Community.
2. Hacer primero una copia local de `HackaHub_TB2_Modelo_Documental_v0.1.hck.json` desde el explorador y abrir únicamente esa copia en Studio. Usar `HackaHub_TB2_Modelo_Documental_v0.2_completo.hck.json` para A o `HackaHub_TB2_Modelo_Documental_v0.2_conceptual.hck.json` para B. Conservar el destino MongoDB `v8.x` y ajustar el nombre y la descripción para identificar el nivel de cobertura.
3. Crear `hackathons`. Añadir primero las claves de raíz, el contexto del evento y sus objetos de inscripción y equipo. Después añadir `retos`, `fases` con requisitos y rúbricas, criterios de rúbrica y, al final, el padrón de participaciones. Para B agregar solo los campos de su tabla.
4. Crear `proyectos`. Añadir claves de raíz, `equipo` con integrantes, `entregas` con grupos, versiones, excepción y recursos, y `resultados`. Para B representar esos bloques como atributos resumidos.
5. Crear `evaluaciones`. Añadir claves y contexto de la asignación, `rubricaAplicada` con sus criterios y `evaluacion` con calificaciones e historial. Para B representar el snapshot y la evaluación como objetos resumidos.
6. Trazar las relaciones entre raíces por ObjectId en este orden: `proyectos.hackathonId → hackathons._id`, `evaluaciones.proyectoId → proyectos._id` y `evaluaciones.hackathonId → hackathons._id`. Cada documento hijo apunta a un padre por referencia, y un padre puede tener cero o muchos hijos. Si la edición no permite una relación, documentar su dirección y cardinalidad en la descripción de la colección.
7. Ordenar el diagrama de izquierda a derecha, `hackathons`, `proyectos` y `evaluaciones`. Usar las descripciones de esta guía, revisar tipos y obligatoriedad en las vistas jerárquicas, guardar, reabrir y verificar los artefactos de revisión.

## Nivel A · Modelo completo recomendado

### Inventario y criterio de conteo

| Colección | Atributos de raíz y anidados con nombre | Colecciones | Subtotal |
| --- | ---: | ---: | ---: |
| `hackathons` | 60 | 1 | 61 |
| `proyectos` | 46 | 1 | 47 |
| `evaluaciones` | 42 | 1 | 43 |
| **Total** | **148** | **3** | **151** |

Se cuenta cada ruta con nombre una vez, incluidos contenedores de arreglos y objetos. El subtotal excluye nodos de elemento sin nombre y las tres líneas de relación. Comprobar cómo los presenta la edición instalada. Los 151 objetos son una estimación base de diseño, no una medición de la aplicación. [Límite de Community](https://hackolade.com/help/Editions.html).

### Convenciones del inventario

`R` indica requerido en su padre y `O` indica opcional y omitido cuando SQL contiene NULL. Los campos requeridos dentro de un subdocumento opcional se exigen cuando este existe. Los arreglos contienen objetos y se dibujan como `array<object>`. Se conservan vacíos cuando el dominio lo admite. `versiones` exige al menos un elemento por grupo existente. Los tipos corresponden a los alias BSON del destino MongoDB. `decimal` es Decimal128.

Los `DATE` civiles son `string` ISO. Los `DATETIME2(0)` se interpretan en `America/Lima` y se convierten a `date` UTC al transformar el lote. La zona no forma parte del valor SQL. Las tres referencias de raíz son `objectId`. Los identificadores SQL son `int` y sirven para trazabilidad o para resolver elementos anidados en su contexto. [Tipos BSON de MongoDB 8.0](https://www.mongodb.com/docs/v8.0/reference/bson-types/).

### `hackathons`

Catálogo y padrón del evento.

- `_id` · `objectId` · R. Identificador único de raíz en MongoDB.
- `hackathonSql` · `int` · R. ID SQL de hackathon.
- `versionEsquema` · `int` · R. Revisión de la estructura documental.
- `nombre` · `string` · R. Nombre mostrado en su contexto.
- `descripcion` · `string` · R. Descripción de negocio del elemento.
- `estado` · `string` · R. Estado operativo del elemento.
- `fechaInicio` · `string` · R. Día civil ISO de inicio.
- `fechaFin` · `string` · R. Día civil ISO de fin.
- `fechaRegistro` · `date` · R. Fecha de registro en evento, como instante UTC.
- `inscripcion` · `object` · R. Ventana de inscripción en días civiles.
  - `inicio` · `string` · R. Primer día civil de inscripción.
  - `fin` · `string` · R. Último día civil de inscripción.
- `configEquipo` · `object` · R. Reglas de tamaño del equipo.
  - `minimo` · `int` · R. Mínimo de integrantes activos.
  - `maximo` · `int` · R. Máximo de integrantes activos.
- `retos` · `array<object>` · R. Lista de retos.
  - `retoSql` · `int` · R. ID SQL de reto.
  - `nombre` · `string` · R. Nombre mostrado en su contexto.
  - `descripcion` · `string` · R. Descripción de negocio del elemento.
  - `estado` · `string` · R. Estado operativo del elemento.
- `fases` · `array<object>` · R. Lista de fases.
  - `faseSql` · `int` · R. ID SQL de fase.
  - `nombre` · `string` · R. Nombre mostrado en su contexto.
  - `descripcion` · `string` · O. Descripción de negocio del elemento.
  - `orden` · `int` · R. Posición del elemento dentro del padre.
  - `fechaInicio` · `date` · R. Fecha de inicio en fases, como instante UTC.
  - `fechaFin` · `date` · R. Fecha de fin en fases, como instante UTC.
  - `estado` · `string` · R. Estado operativo del elemento.
  - `requisitos` · `array<object>` · R. Lista de requisitos.
    - `requisitoSql` · `int` · R. ID SQL de requisito.
    - `titulo` · `string` · R. Título del requisito de la fase.
    - `descripcion` · `string` · R. Descripción de negocio del elemento.
    - `fechaLimite` · `date` · R. Fecha límite en requisitos, como instante UTC.
    - `obligatorio` · `bool` · R. Indica si se exige el requisito.
    - `permiteActualizacion` · `bool` · R. Indica si se admiten nuevas versiones.
    - `estado` · `string` · R. Estado operativo del elemento.
  - `rubricas` · `array<object>` · R. Lista de rubricas.
    - `rubricaSql` · `int` · R. ID SQL de rubrica.
    - `revision` · `int` · R. Revision del bloque rubricas.
    - `retoSql` · `int` · O. ID SQL de reto.
    - `nombre` · `string` · R. Nombre mostrado en su contexto.
    - `descripcion` · `string` · O. Descripción de negocio del elemento.
    - `fechaCreacion` · `date` · R. Fecha de creación en rubricas, como instante UTC.
    - `estado` · `string` · R. Estado operativo del elemento.
    - `criterios` · `array<object>` · R. Criterios y rangos de la rúbrica.
      - `criterioSql` · `int` · R. ID SQL de criterio.
      - `nombre` · `string` · R. Nombre mostrado en su contexto.
      - `descripcion` · `string` · O. Descripción de negocio del elemento.
      - `ponderacion` · `decimal` · R. Peso porcentual del criterio.
      - `puntajeMinimo` · `decimal` · R. Puntaje mínimo admisible.
      - `puntajeMaximo` · `decimal` · R. Puntaje máximo admisible.
      - `orden` · `int` · R. Posición del elemento dentro del padre.
- `participaciones` · `array<object>` · R. Lista de participaciones.
  - `participacionSql` · `int` · R. ID SQL de participacion.
  - `personaSql` · `int` · R. ID SQL de persona.
  - `nombres` · `string` · R. Nombres del bloque participaciones.
  - `apellidos` · `string` · R. Apellidos del bloque participaciones.
  - `tipoRol` · `string` · R. Participante, Jurado u Organizador.
  - `estado` · `string` · R. Estado operativo del elemento.
  - `fechaRegistro` · `date` · R. Fecha de registro en participaciones, como instante UTC.

### `proyectos`

Expediente con equipo, entregas y resultados.

- `_id` · `objectId` · R. Identificador único de raíz en MongoDB.
- `proyectoSql` · `int` · R. ID SQL de proyecto.
- `versionEsquema` · `int` · R. Revisión de la estructura documental.
- `hackathonId` · `objectId` · R. Referencia ObjectId a hackathons._id.
- `retoSql` · `int` · R. ID SQL de reto.
- `nombre` · `string` · R. Nombre mostrado en su contexto.
- `descripcion` · `string` · R. Descripción de negocio del elemento.
- `fechaRegistro` · `date` · R. Fecha de registro en proyecto, como instante UTC.
- `estado` · `string` · R. Estado operativo del elemento.
- `equipo` · `object` · R. Equipo del bloque proyecto.
  - `equipoSql` · `int` · R. ID SQL de equipo.
  - `nombre` · `string` · R. Nombre mostrado en su contexto.
  - `fechaCreacion` · `date` · R. Fecha de creación en equipo, como instante UTC.
  - `estado` · `string` · R. Estado operativo del elemento.
  - `integrantes` · `array<object>` · R. Lista de integrantes.
    - `miembroSql` · `int` · R. ID SQL de miembro.
    - `participacionSql` · `int` · R. ID SQL de participacion.
    - `rolEquipo` · `string` · O. Función del miembro dentro del equipo.
    - `fechaIngreso` · `date` · R. Fecha ingreso de integrantes, como instante UTC.
    - `fechaSalida` · `date` · O. Fecha salida de integrantes, como instante UTC.
- `entregas` · `array<object>` · R. Grupos de entregas por requisito.
  - `faseSql` · `int` · R. ID SQL de fase.
  - `requisitoSql` · `int` · R. ID SQL de requisito.
  - `versiones` · `array<object>` · R. Historial de versiones del grupo.
    - `entregaSql` · `int` · R. ID SQL de entrega.
    - `numeroVersion` · `int` · R. Número consecutivo de la versión.
    - `fechaHoraEntrega` · `date` · R. Instante de recepción en versiones, como instante UTC.
    - `estado` · `string` · R. Estado operativo del elemento.
    - `excepcion` · `object` · O. Motivo y autorización de la versión.
      - `motivo` · `string` · R. Justificación de la excepción.
      - `autorizadoPorParticipacionSql` · `int` · R. ID SQL de autorizado por participacion.
      - `fechaAutorizacion` · `date` · R. Fecha autorizacion de excepcion, como instante UTC.
    - `recursos` · `array<object>` · R. Lista de recursos.
      - `recursoSql` · `int` · R. ID SQL de recurso.
      - `nombre` · `string` · R. Nombre mostrado en su contexto.
      - `tipoRecurso` · `string` · R. Categoría del recurso de entrega.
      - `ubicacion` · `string` · R. Enlace al recurso sin binarios.
      - `descripcion` · `string` · O. Descripción de negocio del elemento.
      - `fechaRegistro` · `date` · R. Fecha de registro en recursos, como instante UTC.
- `resultados` · `array<object>` · R. Lista de resultados.
  - `resultadoSql` · `int` · R. ID SQL de resultado.
  - `faseSql` · `int` · R. ID SQL de fase.
  - `puntajeConsolidado` · `decimal` · R. Valor registrado para el proyecto y la fase.
  - `fechaConsolidacion` · `date` · R. Fecha de consolidación en resultados, como instante UTC.
  - `fechaPublicacion` · `date` · O. Fecha de publicación en resultados, como instante UTC.
  - `estado` · `string` · R. Estado operativo del elemento.

### `evaluaciones`

Asignaciones, evaluaciones e instantánea aplicada.

- `_id` · `objectId` · R. Identificador único de raíz en MongoDB.
- `asignacionSql` · `int` · R. ID SQL de asignacion.
- `versionEsquema` · `int` · R. Revisión de la estructura documental.
- `proyectoId` · `objectId` · R. Referencia ObjectId a proyectos._id.
- `hackathonId` · `objectId` · R. Referencia ObjectId a hackathons._id. Debe coincidir con el evento del proyecto.
- `faseSql` · `int` · R. ID SQL de fase.
- `juradoParticipacionSql` · `int` · R. ID SQL de jurado participacion.
- `fechaAsignacion` · `date` · R. Fecha de asignación en asignación, como instante UTC.
- `rubricaAplicada` · `object` · R. Instantánea de criterios y ponderaciones aplicados.
  - `rubricaSql` · `int` · R. ID SQL de rubrica.
  - `revision` · `int` · R. Revision del bloque rubricaAplicada.
  - `retoSql` · `int` · O. ID SQL de reto.
  - `nombre` · `string` · R. Nombre mostrado en su contexto.
  - `criterios` · `array<object>` · R. Criterios y rangos de la rúbrica.
    - `criterioSql` · `int` · R. ID SQL de criterio. Se resuelve en la instantánea.
    - `nombre` · `string` · R. Nombre mostrado en su contexto.
    - `descripcion` · `string` · O. Descripción de negocio del elemento.
    - `orden` · `int` · R. Posición del elemento dentro del padre.
    - `ponderacion` · `decimal` · R. Peso porcentual del criterio.
    - `puntajeMinimo` · `decimal` · R. Puntaje mínimo admisible.
    - `puntajeMaximo` · `decimal` · R. Puntaje máximo admisible.
- `evaluacion` · `object` · O. Evaluación opcional de la asignación.
  - `evaluacionSql` · `int` · R. ID SQL de evaluacion.
  - `estado` · `string` · R. Estado operativo del elemento.
  - `fechaInicio` · `date` · O. Fecha de inicio en evaluacion, como instante UTC.
  - `fechaFinalizacion` · `date` · O. Fecha de cierre en evaluacion, como instante UTC.
  - `comentarioGeneral` · `string` · O. Comentario general del jurado.
  - `calificaciones` · `array<object>` · R. Calificaciones registradas por criterio.
    - `calificacionSql` · `int` · R. ID SQL de calificacion.
    - `criterioSql` · `int` · R. ID SQL de criterio. Se resuelve en la instantánea.
    - `puntaje` · `decimal` · R. Puntaje otorgado al criterio.
    - `observacion` · `string` · O. Observación sobre el puntaje otorgado.
  - `historial` · `array<object>` · R. Cambios de calificación o estado.
    - `historialSql` · `int` · R. ID SQL de historial.
    - `criterioSql` · `int` · O. ID SQL de criterio. Se resuelve en la instantánea.
    - `responsableParticipacionSql` · `int` · R. ID SQL de responsable participacion.
    - `tipoCambio` · `string` · R. Categoría del cambio de historial.
    - `campoModificado` · `string` · R. Campo afectado por el cambio.
    - `valorAnterior` · `string` · O. Valor previo preservado como texto.
    - `valorNuevo` · `string` · O. Valor posterior preservado como texto.
    - `fechaCambio` · `date` · R. Fecha cambio de historial, como instante UTC.
    - `motivoCambio` · `string` · O. Justificación del cambio, cuando consta.

### Controles que se anotan como reglas de negocio

- **Estructura con `$jsonSchema`.** Registrar tipos, obligatoriedad, esquema de elementos y los tres roles. Un objeto de excepción presente requiere sus tres campos. Los topes de arreglo son controles operativos preliminares. Justificar y aprobar cualquier tope antes de incorporarlo como validador definitivo.
- **Expresiones compatibles dentro del documento.** Documentar orden cronológico, rangos, secuencia y unicidad de claves internas. Un índice multikey no evita que una clave se repita dentro del mismo documento.
- **Integridad entre colecciones.** Resolver las referencias ObjectId y sus IDs SQL contextuales en scripts o aplicación. C3 exige resolver la rúbrica bajo la misma fase evaluada y verificar el reto si la rúbrica es específica. El snapshot conserva los criterios aplicados. La evaluación tiene ámbito de proyecto y fase, sin enlace a una versión de entrega.
- **Reconciliación SQL.** Comparar el inventario de las 18 tablas, las claves de origen, los 187 registros y los seis resultados, además de la conversión de fechas y decimales. Medir el tamaño real BSON antes de cargar. Guardar el límite de 16 MiB como restricción de plataforma y el umbral de 8 MiB como alerta operativa preliminar. Si se alcanzan los topes, separar el padrón, versiones o historial en estructuras aprobadas que conserven la trazabilidad. [Validadores MongoDB 8.0](https://www.mongodb.com/docs/v8.0/reference/operator/query/jsonschema/) · [Límite de documento](https://www.mongodb.com/docs/v8.0/core/document/).

### Relaciones y cardinalidades

Las tres líneas entre raíces son referencias lógicas de muchos a uno, obligatorias desde el hijo. `evaluaciones.hackathonId` duplica el contexto para lecturas por evento y debe coincidir con `proyectos.hackathonId`. Usar las descripciones de campos para los vínculos anidados: reto, fase y participación pertenecen al evento, requisito y rúbrica pertenecen a la fase, y criterio pertenece a la rúbrica o a su snapshot según el contexto. Un ID `*Sql` no se conecta como si fuera un ObjectId. No agregar una relación entre la evaluación y la versión de entrega.

## Nivel B · Vista conceptual resumida para Community

Etiquetar el título del modelo y cualquier PDF o imagen como **Vista conceptual resumida**. En este nivel, los objetos y arreglos se muestran como bloques con descripción y sin desplegar su forma completa. El diccionario del nivel A acompaña la vista.

| Colección | Atributos incluidos |
| --- | --- |
| `hackathons` | `_id`, `hackathonSql`, `versionEsquema`, `nombre`, `estado`, `inscripcion`, `retos`, `fases`, `participaciones` |
| `proyectos` | `_id`, `proyectoSql`, `versionEsquema`, `hackathonId`, `retoSql`, `nombre`, `equipo`, `entregas`, `resultados` |
| `evaluaciones` | `_id`, `asignacionSql`, `versionEsquema`, `proyectoId`, `hackathonId`, `faseSql`, `juradoParticipacionSql`, `rubricaAplicada`, `evaluacion` |

El subtotal es de **30 objetos base**, 27 atributos y 3 colecciones. Contar también los nodos que Studio cree automáticamente y revisar si la herramienta considera otros objetos. Trabajar con un margen inicial de 45 sobre el límite de 50, guardar y reabrir para confirmar el conteo. Si se supera el margen, reducir primero los bloques de detalle visual y conservar las claves y referencias de raíz. No utilizar una licencia de prueba.

Se pierde la inspección visual de los tipos y la obligatoriedad internos, la jerarquía fase–requisito–rúbrica–criterio, la identidad de cada versión y sus recursos, las fechas y condiciones de excepción, la composición de resultados y el detalle de calificaciones e historial. Tampoco se ven todas las fechas, campos descriptivos y claves SQL anidadas. La vista es apta para explicar fronteras y referencias. El nivel A sigue siendo la especificación de atributos, y los validadores se revisarán por separado. [Ediciones de Hackolade](https://hackolade.com/help/Editions.html).

## Comprobaciones para la sesión supervisada

1. Guardar localmente con la extensión `.hck.json` y conservar la copia editable junto a estos Markdown. En Studio activar la preferencia de guardar con esa extensión si fuera necesario. Guardar con `Ctrl+S` solo después de confirmar que la ruta pertenece a la copia. No editar el JSON a mano ni sustituirlo por PDF. [Guardado de modelos](https://hackolade.com/help/Createyourfirstdatamodel.html) · [Opciones de extensión](https://hackolade.com/help/Optionsdialog.html).
2. Cerrar y reabrir el archivo guardado. Verificar que el destino indica MongoDB v8.x, que están las tres raíces y que las referencias y la cobertura corresponden al nivel elegido. Revisar los casos más profundos en A: `fases[].rubricas[].criterios[]`, `entregas[].versiones[].recursos[]` y `evaluacion.historial[]`. En B verificar los rótulos de alcance y el recuento real. Registrar cualquier limitación de tipos o relaciones de la edición instalada.
3. Si la sesión autoriza exportar una representación del **modelo**, usar `File > Print Diagram` para PDF o PNG, según disponibilidad. Abrir la salida y comprobar que se leen los nombres, la dirección de las relaciones y el rótulo de cobertura; verificar el recorte y la legibilidad de la jerarquía si se exporta por colección. Guardar la exportación como evidencia separada del editable. No se requiere conexión a bases de datos ni exportación de registros. [Impresión y exportación de diagramas](https://hackolade.com/help/Printadiagram.html).
