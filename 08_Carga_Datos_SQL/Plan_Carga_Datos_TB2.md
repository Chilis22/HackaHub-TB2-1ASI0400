# Plan de carga relacional · HackaHub TB2

InnovaCore · UPC · 1ASI0400 · 27 de noviembre de 2026

**Estado:** candidato para revisión del arquitecto. La verificación de esta etapa fue estática. La carga y el verificador SQL quedan pendientes de ejecución.

La única fuente del esquema fue [el DDL acumulado C1–C4](../03_SQL_Candidato/HackaHub_TB2_Candidato_Correcciones1a4.sql), con SHA-256 `3606ACF04E780018C1F688C4CF32883DBED4E7B81488E8C06DB3BB6453497574`. Define 18 tablas, 127 atributos y 88 restricciones explícitas, distribuidas en 18 PK, 29 FK, 14 UNIQUE, 14 CHECK y 13 DEFAULT.

## Orden de inserción e inventario

| Orden | Tabla | Filas | Depende de |
| ---: | --- | ---: | --- |
| 1 | `PERSONA` | 18 | — |
| 2 | `HACKATHON` | 3 | — |
| 3 | `PARTICIPACION_HACKATHON` | 19 | `PERSONA`, `HACKATHON` |
| 4 | `RETO` | 5 | `HACKATHON` |
| 5 | `FASE` | 6 | `HACKATHON` |
| 6 | `REQUISITO_ENTREGA` | 7 | `FASE` |
| 7 | `EQUIPO` | 5 | `HACKATHON` |
| 8 | `MIEMBRO_EQUIPO` | 10 | `EQUIPO`, `PARTICIPACION_HACKATHON` |
| 9 | `PROYECTO` | 5 | `EQUIPO`, `RETO` |
| 10 | `ENTREGA` | 9 | `PROYECTO`, `REQUISITO_ENTREGA`, `PARTICIPACION_HACKATHON` |
| 11 | `RECURSO_ENTREGA` | 16 | `ENTREGA` |
| 12 | `RUBRICA` | 6 | `FASE`, `RETO` |
| 13 | `CRITERIO` | 12 | `RUBRICA` |
| 14 | `ASIGNACION_JURADO` | 14 | `PARTICIPACION_HACKATHON`, `PROYECTO`, `FASE`, `RUBRICA` |
| 15 | `EVALUACION` | 14 | `ASIGNACION_JURADO` |
| 16 | `CALIFICACION_CRITERIO` | 25 | `EVALUACION`, `CRITERIO` |
| 17 | `HISTORIAL_EVALUACION` | 7 | `EVALUACION`, `CRITERIO`, `PARTICIPACION_HACKATHON` |
| 18 | `RESULTADO` | 6 | `PROYECTO`, `FASE` |
| | **Total** | **187** | |

Cada tabla tiene una PK `INT IDENTITY(1,1)`. El DML omite esas columnas y captura con `SCOPE_IDENTITY()` el valor real inmediatamente después de cada inserción individual cuyo identificador se reutiliza. Los identificadores de filas sin dependientes pueden generarse en inserciones agrupadas. La carga tolera huecos o semillas avanzadas. Un rollback revierte filas, pero puede consumir valores IDENTITY.

## Escenarios al 27 de noviembre de 2026

| Hackathon | Estado al corte | Casos |
| --- | --- | --- |
| Laboratorio de Agua | Finalizada | Dos equipos y dos retos. Ambos proyectos completan las dos fases. Pulso Hídrico tiene dos versiones del prototipo. Mapa de Cuenca entrega la demostración después del plazo con autorización del organizador. Los cuatro resultados están publicados. |
| Ciudades Accesibles | En curso | Dos equipos y dos retos. La primera fase deja un resultado publicado y otro consolidado. Ruta Incluyente entrega la demostración, con una evaluación en curso y otra pendiente. Señal Clara aún tiene una entrega obligatoria pendiente. Existe un anexo opcional sin entrega. |
| Energía Circular | Inscripciones abiertas | Circuito Vivo y sus dos integrantes se registran el 18 de noviembre, y Medidor Circular el 19. Las dos fases siguen programadas para diciembre. Las rúbricas son borradores y aún no hay entregas ni evaluaciones. |

Los equipos tienen dos integrantes activos. Una participación retirada queda fuera de los equipos. Un mismo jurado participa en dos eventos con participaciones distintas. Las personas usan alias ficticios y el dominio reservado `.example`. Los enlaces de recursos también son ficticios. Las fechas se fijan como valores del escenario y el DML las declara explícitamente para evitar cambios según el día de ejecución.

## C1–C4 y reglas de negocio

- **C1.** `CK_ENTREGA_AutorizacionExcepcion` exige un autorizador cuando se registra un motivo. El caso tardío incluye fecha de autorización y organizador del mismo evento. Los demás casos dejan los tres campos en NULL.
- **C2.** Cada hackathon tiene órdenes de fase 1 y 2. «Evidencia técnica» se reutiliza entre fases, y el anexo de la segunda fase de Ciudades Accesibles tiene un título distinto dentro de esa fase.
- **C3.** La asignación suministra `idRubrica` y `idFase` de un mismo contexto. La rúbrica específica de la segunda fase de Ciudades Accesibles corresponde al reto de Ruta Incluyente. Cada calificación utiliza un criterio de la rúbrica asignada.
- **C4.** Las participaciones usan exactamente `Participante`, `Jurado` y `Organizador`. Los miembros, evaluadores y autorizadores se vinculan mediante la participación del evento que corresponde.
- Las versiones se numeran de forma consecutiva donde se admiten actualizaciones. Las primeras versiones sustituidas conservan recursos y fecha para trazar su evolución.
- Cada rúbrica tiene dos criterios en la escala 0–100, con pesos 60 y 40. Cada resultado usa la media de los puntajes ponderados de los dos jurados con evaluación finalizada en ese proyecto y fase. El resultado se registra con cuatro decimales. Una publicación es posterior a la consolidación.
- Los estados operativos, los roles contextuales, el cierre por fase, la escala común y la fórmula de consolidación son convenciones de esta carga. El DDL solo limita por CHECK el dominio de `tipoRol` entre los campos de estado y rol descritos. El verificador revisa varias de estas reglas de negocio de forma explícita.

## Casos para las consultas posteriores

1. Hackathons por estado y ventana de inscripción.
2. Participaciones por rol, estado y evento.
3. Jurados con participación en más de un evento.
4. Equipos y miembros activos frente al mínimo y máximo.
5. Retos, proyectos y equipos del mismo evento.
6. Fases ordenadas por evento y requisitos por obligatoriedad.
7. Entregas obligatorias pendientes por proyecto y fase.
8. Entregas oportunas y tardías frente a la fecha límite.
9. Excepciones por organizador y evento.
10. Última versión de cada entrega y tiempo entre revisiones.
11. Cantidad y tipos de recursos por versión.
12. Asignaciones y carga de trabajo por jurado y fase.
13. Avance de evaluaciones pendientes, parciales y finalizadas.
14. Puntaje ponderado por evaluación y promedio entre jurados.
15. Clasificación de proyectos y estado de publicación por fase.
16. Historial de ajustes de puntaje y cierres por responsable.

Posibles procedimientos almacenados para una etapa posterior: registrar una nueva versión con autorización cuando corresponda, finalizar una evaluación completa y consolidar o publicar resultados por fase. Posibles funciones: calcular el puntaje ponderado por evaluación y devolver el cumplimiento de requisitos de un proyecto por fase.

## Archivos

- `HackaHub_TB2_Carga_Datos_Candidato.sql` contiene los INSERT ordenados, la captura de IDENTITY, los guardas y una transacción con rollback ante errores.
- `HackaHub_TB2_Verificar_Carga.sql` muestra conteos y comprueba las restricciones críticas, las relaciones de negocio y el recálculo de los resultados. Solo lee tablas persistentes y usa una variable de tabla para los conteos.
- `Plan_Carga_Datos_TB2.md` documenta alcance, esquema, escenarios y procedimiento de revisión.

## Pendientes y ejecución posterior

1. El arquitecto debe revisar la convención de estados, la política de autorización, los casos pendientes y la fórmula de puntuación. La revisión estática contrastó columnas, nulos, longitudes, referencias, unicidad, cronología y resultados. Queda pendiente comprobar la sintaxis y el funcionamiento en SQL Server bajo el esquema desplegado.
2. Tras autorización, aprovisionar de forma independiente `HackaHub_TB2_Carga_Prueba` con el esquema C1–C4 en `dbo`. El DDL aprobado contiene `USE HackaHub`. El aprovisionamiento futuro debe dirigir al entorno de prueba mediante una copia de trabajo controlada que adapte solo ese selector de base. Mantener intacto el original y revisar que las 18 tablas estén vacías y las restricciones activas.
3. En una sesión dedicada sin transacciones abiertas ni escritores concurrentes, seleccionar `HackaHub_TB2_Carga_Prueba`, revisar `DB_NAME()` y habilitar `@HabilitarCarga = 1` en una copia de ejecución aprobada. Ejecutar el archivo completo. La protección por nombre y el control de tablas vacías evitan cargar en las bases existentes o duplicar un lote confirmado.
4. Ejecutar el verificador en la misma base y conservar los conteos y las comprobaciones para el arquitecto. Ante fallos durante el DML, revisar el error y verificar el rollback antes de reintentar. Si la carga ya confirmó pero la verificación falla, conservar la evidencia y solicitar una decisión antes de intervenir.

## Ajuste cronológico v2

Circuito Vivo, sus integrantes y Medidor Circular quedan registrados durante las inscripciones y antes del corte del 27 de noviembre. Las fechas de la hackathon, sus fases y sus requisitos futuros se conservaron.

La comparación con el ZIP anterior confirmó cuatro líneas modificadas, con un solo byte distinto por línea. Se conservaron las 187 filas, las 18 tablas, la captura dinámica de IDENTITY y las protecciones de ejecución. La revisión estática volvió a comprobar las 29 FK y las 14 restricciones UNIQUE. Los CHECK y DEFAULT del DDL, así como los datos de los demás escenarios y el verificador, conservaron su contenido. La prueba en SQL Server queda pendiente de autorización.

```diff
--- DML v1
+++ DML v2
@@ -382 +382 @@
-        (@H3, N'Circuito Vivo', N'2026-12-18T09:00:00', N'Activo');
+        (@H3, N'Circuito Vivo', N'2026-11-18T09:00:00', N'Activo');
@@ -397,2 +397,2 @@
-        (@H3T1, @H3P9, N'Coordinación', N'2026-12-18T10:00:00', NULL),
-        (@H3T1, @H3P10, N'Desarrollo', N'2026-12-18T10:00:00', NULL);
+        (@H3T1, @H3P9, N'Coordinación', N'2026-11-18T10:00:00', NULL),
+        (@H3T1, @H3P10, N'Desarrollo', N'2026-11-18T10:00:00', NULL);
@@ -424 +424 @@
-        (@H3T1, @H3R1, N'Medidor Circular', N'Propuesta del equipo ficticio Circuito Vivo.', N'2026-12-19T09:00:00', N'Registrado');
+        (@H3T1, @H3R1, N'Medidor Circular', N'Propuesta del equipo ficticio Circuito Vivo.', N'2026-11-19T09:00:00', N'Registrado');
```

## Esquema revisado

En el inventario, los atributos marcados `(NULL)` son opcionales. Todos los demás son `NOT NULL`.

### PERSONA

Atributos: `idPersona INT` (PK, IDENTITY), `nombres NVARCHAR(120)`, `apellidos NVARCHAR(120)`, `correo NVARCHAR(254)`, `institucion NVARCHAR(180)` (NULL), `fechaRegistro DATETIME2(0)`.

Restricciones: UNIQUE `UQ_PERSONA_correo`.

Valores predeterminados: `fechaRegistro` → `SYSDATETIME()`.

### HACKATHON

Atributos: `idHackathon INT` (PK, IDENTITY), `nombre NVARCHAR(180)`, `descripcion NVARCHAR(1000)`, `fechaInicio DATE`, `fechaFin DATE`, `fechaInicioInscripcion DATE`, `fechaFinInscripcion DATE`, `minimoIntegrantesEquipo INT`, `maximoIntegrantesEquipo INT`, `estado NVARCHAR(30)`, `fechaRegistro DATETIME2(0)`.

Restricciones: CHECK `CK_HACKATHON_MinimoIntegrantes`, CHECK `CK_HACKATHON_RangoIntegrantes`, CHECK `CK_HACKATHON_RangoFechas`, CHECK `CK_HACKATHON_RangoInscripcion`.

Valores predeterminados: `fechaRegistro` → `SYSDATETIME()`.

### PARTICIPACION_HACKATHON

Atributos: `idParticipacion INT` (PK, IDENTITY), `idPersona INT`, `idHackathon INT`, `tipoRol NVARCHAR(30)`, `fechaRegistro DATETIME2(0)`, `estado NVARCHAR(30)`.

FK: `idPersona` → `PERSONA(idPersona)` · `idHackathon` → `HACKATHON(idHackathon)`.

Restricciones: UNIQUE `UQ_PARTICIPACION_PersonaHackathon`, CHECK `CK_PARTICIPACION_TipoRol`.

Valores predeterminados: `fechaRegistro` → `SYSDATETIME()`.

### RETO

Atributos: `idReto INT` (PK, IDENTITY), `idHackathon INT`, `nombre NVARCHAR(180)`, `descripcion NVARCHAR(1000)`, `estado NVARCHAR(30)`.
FK: `idHackathon` → `HACKATHON(idHackathon)`.

Restricciones: UNIQUE `UQ_RETO_HackathonNombre`.

### FASE

Atributos: `idFase INT` (PK, IDENTITY), `idHackathon INT`, `nombre NVARCHAR(150)`, `descripcion NVARCHAR(1000)` (NULL), `orden INT`, `fechaInicio DATETIME2(0)`, `fechaFin DATETIME2(0)`, `estado NVARCHAR(30)`.

FK: `idHackathon` → `HACKATHON(idHackathon)`.

Restricciones: UNIQUE `UQ_FASE_HackathonOrden`, CHECK `CK_FASE_Orden`, CHECK `CK_FASE_RangoFechas`.

### REQUISITO_ENTREGA

Atributos: `idRequisitoEntrega INT` (PK, IDENTITY), `idFase INT`, `titulo NVARCHAR(180)`, `descripcion NVARCHAR(1000)`, `fechaLimite DATETIME2(0)`, `obligatorio BIT`, `permiteActualizacion BIT`, `estado NVARCHAR(30)`.

FK: `idFase` → `FASE(idFase)`.

Restricciones: UNIQUE `UQ_REQUISITO_ENTREGA_FaseTitulo`.

### EQUIPO

Atributos: `idEquipo INT` (PK, IDENTITY), `idHackathon INT`, `nombre NVARCHAR(150)`, `fechaCreacion DATETIME2(0)`, `estado NVARCHAR(30)`.

FK: `idHackathon` → `HACKATHON(idHackathon)`.

Restricciones: UNIQUE `UQ_EQUIPO_HackathonNombre`.

Valores predeterminados: `fechaCreacion` → `SYSDATETIME()`.

### MIEMBRO_EQUIPO

Atributos: `idMiembroEquipo INT` (PK, IDENTITY), `idEquipo INT`, `idParticipacion INT`, `rolEquipo NVARCHAR(50)` (NULL), `fechaIngreso DATETIME2(0)`, `fechaSalida DATETIME2(0)` (NULL).

FK: `idEquipo` → `EQUIPO(idEquipo)` · `idParticipacion` → `PARTICIPACION_HACKATHON(idParticipacion)`.

Restricciones: CHECK `CK_MIEMBRO_EQUIPO_Fechas`.

Valores predeterminados: `fechaIngreso` → `SYSDATETIME()`.

### PROYECTO

Atributos: `idProyecto INT` (PK, IDENTITY), `idEquipo INT`, `idReto INT`, `nombre NVARCHAR(180)`, `descripcion NVARCHAR(1000)`, `fechaRegistro DATETIME2(0)`, `estado NVARCHAR(30)`.

FK: `idEquipo` → `EQUIPO(idEquipo)` · `idReto` → `RETO(idReto)`.

Restricciones: UNIQUE `UQ_PROYECTO_idEquipo`.

Valores predeterminados: `fechaRegistro` → `SYSDATETIME()`.

### ENTREGA

Atributos: `idEntrega INT` (PK, IDENTITY), `idProyecto INT`, `idRequisitoEntrega INT`, `numeroVersion INT`, `fechaHoraEntrega DATETIME2(0)`, `estado NVARCHAR(30)`, `motivoExcepcion NVARCHAR(1000)` (NULL), `idAutorizadoPor INT` (NULL), `fechaAutorizacionExcepcion DATETIME2(0)` (NULL).

FK: `idProyecto` → `PROYECTO(idProyecto)` · `idRequisitoEntrega` → `REQUISITO_ENTREGA(idRequisitoEntrega)` · `idAutorizadoPor` → `PARTICIPACION_HACKATHON(idParticipacion)`.

Restricciones: UNIQUE `UQ_ENTREGA_ProyectoRequisitoVersion`, CHECK `CK_ENTREGA_NumeroVersion`, CHECK `CK_ENTREGA_AutorizacionExcepcion`.

Valores predeterminados: `numeroVersion` → `1`, `fechaHoraEntrega` → `SYSDATETIME()`.

### RECURSO_ENTREGA

Atributos: `idRecursoEntrega INT` (PK, IDENTITY), `idEntrega INT`, `nombre NVARCHAR(180)`, `tipoRecurso NVARCHAR(50)`, `ubicacion NVARCHAR(2048)`, `descripcion NVARCHAR(1000)` (NULL), `fechaRegistro DATETIME2(0)`.

FK: `idEntrega` → `ENTREGA(idEntrega)`.

Valores predeterminados: `fechaRegistro` → `SYSDATETIME()`.

### RUBRICA

Atributos: `idRubrica INT` (PK, IDENTITY), `idFase INT`, `idReto INT` (NULL), `nombre NVARCHAR(180)`, `descripcion NVARCHAR(1000)` (NULL), `fechaCreacion DATETIME2(0)`, `estado NVARCHAR(30)`.

FK: `idFase` → `FASE(idFase)` · `idReto` → `RETO(idReto)`.

Restricciones: UNIQUE `UQ_RUBRICA_RubricaFase`.

Valores predeterminados: `fechaCreacion` → `SYSDATETIME()`.

### CRITERIO

Atributos: `idCriterio INT` (PK, IDENTITY), `idRubrica INT`, `nombre NVARCHAR(150)`, `descripcion NVARCHAR(1000)` (NULL), `ponderacion DECIMAL(5,2)`, `puntajeMinimo DECIMAL(8,2)`, `puntajeMaximo DECIMAL(8,2)`, `orden INT`.

FK: `idRubrica` → `RUBRICA(idRubrica)`.

Restricciones: UNIQUE `UQ_CRITERIO_RubricaOrden`, CHECK `CK_CRITERIO_Ponderacion`, CHECK `CK_CRITERIO_RangoPuntaje`, CHECK `CK_CRITERIO_Orden`.

### ASIGNACION_JURADO

Atributos: `idAsignacionJurado INT` (PK, IDENTITY), `idParticipacionJurado INT`, `idProyecto INT`, `idFase INT`, `fechaAsignacion DATETIME2(0)`, `idRubrica INT`.

FK: `idParticipacionJurado` → `PARTICIPACION_HACKATHON(idParticipacion)` · `idProyecto` → `PROYECTO(idProyecto)` · `idFase` → `FASE(idFase)` · `idRubrica, idFase` → `RUBRICA(idRubrica, idFase)`.

Restricciones: UNIQUE `UQ_ASIGNACION_JURADO_Contexto`.

Valores predeterminados: `fechaAsignacion` → `SYSDATETIME()`.

### EVALUACION

Atributos: `idEvaluacion INT` (PK, IDENTITY), `idAsignacionJurado INT`, `fechaInicio DATETIME2(0)` (NULL), `fechaFinalizacion DATETIME2(0)` (NULL), `comentarioGeneral NVARCHAR(1000)` (NULL), `estado NVARCHAR(30)`.

FK: `idAsignacionJurado` → `ASIGNACION_JURADO(idAsignacionJurado)`.

Restricciones: UNIQUE `UQ_EVALUACION_idAsignacionJurado`, CHECK `CK_EVALUACION_Fechas`.

### CALIFICACION_CRITERIO

Atributos: `idCalificacionCriterio INT` (PK, IDENTITY), `idEvaluacion INT`, `idCriterio INT`, `puntaje DECIMAL(8,2)`, `observacion NVARCHAR(1000)` (NULL).

FK: `idEvaluacion` → `EVALUACION(idEvaluacion)` · `idCriterio` → `CRITERIO(idCriterio)`.

Restricciones: UNIQUE `UQ_CALIFICACION_EvaluacionCriterio`.

### HISTORIAL_EVALUACION

Atributos: `idHistorialEvaluacion INT` (PK, IDENTITY), `idEvaluacion INT`, `idCriterio INT` (NULL), `idResponsable INT`, `tipoCambio NVARCHAR(50)`, `campoModificado NVARCHAR(100)`, `valorAnterior NVARCHAR(1000)` (NULL), `valorNuevo NVARCHAR(1000)` (NULL), `fechaCambio DATETIME2(0)`, `motivoCambio NVARCHAR(1000)` (NULL).

FK: `idEvaluacion` → `EVALUACION(idEvaluacion)` · `idCriterio` → `CRITERIO(idCriterio)` · `idResponsable` → `PARTICIPACION_HACKATHON(idParticipacion)`.

Valores predeterminados: `fechaCambio` → `SYSDATETIME()`.

### RESULTADO

Atributos: `idResultado INT` (PK, IDENTITY), `idProyecto INT`, `idFase INT`, `puntajeConsolidado DECIMAL(10,4)`, `fechaConsolidacion DATETIME2(0)`, `fechaPublicacion DATETIME2(0)` (NULL), `estado NVARCHAR(30)`.

FK: `idProyecto` → `PROYECTO(idProyecto)` · `idFase` → `FASE(idFase)`.

Restricciones: UNIQUE `UQ_RESULTADO_ProyectoFase`.

Valores predeterminados: `fechaConsolidacion` → `SYSDATETIME()`.
