# Diccionario de datos

## SQL Server

El esquema contiene 18 tablas, 127 columnas y 88 restricciones. El CHECK de PARTICIPACION_HACKATHON.tipoRol admite Participante, Jurado y Organizador. El [DDL](../01_SQL_Server/02_Creacion/Crear_Esquema.sql) contiene claves, restricciones y valores predeterminados.

| Tabla | Campo | Tipo | Nulabilidad |
| --- | --- | --- | --- |
| PERSONA | idPersona | INT | NOT NULL |
| PERSONA | nombres | NVARCHAR(120) | NOT NULL |
| PERSONA | apellidos | NVARCHAR(120) | NOT NULL |
| PERSONA | correo | NVARCHAR(254) | NOT NULL |
| PERSONA | institucion | NVARCHAR(180) | NULL |
| PERSONA | fechaRegistro | DATETIME2(0) | NOT NULL |
| HACKATHON | idHackathon | INT | NOT NULL |
| HACKATHON | nombre | NVARCHAR(180) | NOT NULL |
| HACKATHON | descripcion | NVARCHAR(1000) | NOT NULL |
| HACKATHON | fechaInicio | DATE | NOT NULL |
| HACKATHON | fechaFin | DATE | NOT NULL |
| HACKATHON | fechaInicioInscripcion | DATE | NOT NULL |
| HACKATHON | fechaFinInscripcion | DATE | NOT NULL |
| HACKATHON | minimoIntegrantesEquipo | INT | NOT NULL |
| HACKATHON | maximoIntegrantesEquipo | INT | NOT NULL |
| HACKATHON | estado | NVARCHAR(30) | NOT NULL |
| HACKATHON | fechaRegistro | DATETIME2(0) | NOT NULL |
| PARTICIPACION_HACKATHON | idParticipacion | INT | NOT NULL |
| PARTICIPACION_HACKATHON | idPersona | INT | NOT NULL |
| PARTICIPACION_HACKATHON | idHackathon | INT | NOT NULL |
| PARTICIPACION_HACKATHON | tipoRol | NVARCHAR(30) | NOT NULL |
| PARTICIPACION_HACKATHON | fechaRegistro | DATETIME2(0) | NOT NULL |
| PARTICIPACION_HACKATHON | estado | NVARCHAR(30) | NOT NULL |
| RETO | idReto | INT | NOT NULL |
| RETO | idHackathon | INT | NOT NULL |
| RETO | nombre | NVARCHAR(180) | NOT NULL |
| RETO | descripcion | NVARCHAR(1000) | NOT NULL |
| RETO | estado | NVARCHAR(30) | NOT NULL |
| FASE | idFase | INT | NOT NULL |
| FASE | idHackathon | INT | NOT NULL |
| FASE | nombre | NVARCHAR(150) | NOT NULL |
| FASE | descripcion | NVARCHAR(1000) | NULL |
| FASE | orden | INT | NOT NULL |
| FASE | fechaInicio | DATETIME2(0) | NOT NULL |
| FASE | fechaFin | DATETIME2(0) | NOT NULL |
| FASE | estado | NVARCHAR(30) | NOT NULL |
| REQUISITO_ENTREGA | idRequisitoEntrega | INT | NOT NULL |
| REQUISITO_ENTREGA | idFase | INT | NOT NULL |
| REQUISITO_ENTREGA | titulo | NVARCHAR(180) | NOT NULL |
| REQUISITO_ENTREGA | descripcion | NVARCHAR(1000) | NOT NULL |
| REQUISITO_ENTREGA | fechaLimite | DATETIME2(0) | NOT NULL |
| REQUISITO_ENTREGA | obligatorio | BIT | NOT NULL |
| REQUISITO_ENTREGA | permiteActualizacion | BIT | NOT NULL |
| REQUISITO_ENTREGA | estado | NVARCHAR(30) | NOT NULL |
| EQUIPO | idEquipo | INT | NOT NULL |
| EQUIPO | idHackathon | INT | NOT NULL |
| EQUIPO | nombre | NVARCHAR(150) | NOT NULL |
| EQUIPO | fechaCreacion | DATETIME2(0) | NOT NULL |
| EQUIPO | estado | NVARCHAR(30) | NOT NULL |
| MIEMBRO_EQUIPO | idMiembroEquipo | INT | NOT NULL |
| MIEMBRO_EQUIPO | idEquipo | INT | NOT NULL |
| MIEMBRO_EQUIPO | idParticipacion | INT | NOT NULL |
| MIEMBRO_EQUIPO | rolEquipo | NVARCHAR(50) | NULL |
| MIEMBRO_EQUIPO | fechaIngreso | DATETIME2(0) | NOT NULL |
| MIEMBRO_EQUIPO | fechaSalida | DATETIME2(0) | NULL |
| PROYECTO | idProyecto | INT | NOT NULL |
| PROYECTO | idEquipo | INT | NOT NULL |
| PROYECTO | idReto | INT | NOT NULL |
| PROYECTO | nombre | NVARCHAR(180) | NOT NULL |
| PROYECTO | descripcion | NVARCHAR(1000) | NOT NULL |
| PROYECTO | fechaRegistro | DATETIME2(0) | NOT NULL |
| PROYECTO | estado | NVARCHAR(30) | NOT NULL |
| ENTREGA | idEntrega | INT | NOT NULL |
| ENTREGA | idProyecto | INT | NOT NULL |
| ENTREGA | idRequisitoEntrega | INT | NOT NULL |
| ENTREGA | numeroVersion | INT | NOT NULL |
| ENTREGA | fechaHoraEntrega | DATETIME2(0) | NOT NULL |
| ENTREGA | estado | NVARCHAR(30) | NOT NULL |
| ENTREGA | motivoExcepcion | NVARCHAR(1000) | NULL |
| ENTREGA | idAutorizadoPor | INT | NULL |
| ENTREGA | fechaAutorizacionExcepcion | DATETIME2(0) | NULL |
| RECURSO_ENTREGA | idRecursoEntrega | INT | NOT NULL |
| RECURSO_ENTREGA | idEntrega | INT | NOT NULL |
| RECURSO_ENTREGA | nombre | NVARCHAR(180) | NOT NULL |
| RECURSO_ENTREGA | tipoRecurso | NVARCHAR(50) | NOT NULL |
| RECURSO_ENTREGA | ubicacion | NVARCHAR(2048) | NOT NULL |
| RECURSO_ENTREGA | descripcion | NVARCHAR(1000) | NULL |
| RECURSO_ENTREGA | fechaRegistro | DATETIME2(0) | NOT NULL |
| RUBRICA | idRubrica | INT | NOT NULL |
| RUBRICA | idFase | INT | NOT NULL |
| RUBRICA | idReto | INT | NULL |
| RUBRICA | nombre | NVARCHAR(180) | NOT NULL |
| RUBRICA | descripcion | NVARCHAR(1000) | NULL |
| RUBRICA | fechaCreacion | DATETIME2(0) | NOT NULL |
| RUBRICA | estado | NVARCHAR(30) | NOT NULL |
| CRITERIO | idCriterio | INT | NOT NULL |
| CRITERIO | idRubrica | INT | NOT NULL |
| CRITERIO | nombre | NVARCHAR(150) | NOT NULL |
| CRITERIO | descripcion | NVARCHAR(1000) | NULL |
| CRITERIO | ponderacion | DECIMAL(5,2) | NOT NULL |
| CRITERIO | puntajeMinimo | DECIMAL(8,2) | NOT NULL |
| CRITERIO | puntajeMaximo | DECIMAL(8,2) | NOT NULL |
| CRITERIO | orden | INT | NOT NULL |
| ASIGNACION_JURADO | idAsignacionJurado | INT | NOT NULL |
| ASIGNACION_JURADO | idParticipacionJurado | INT | NOT NULL |
| ASIGNACION_JURADO | idProyecto | INT | NOT NULL |
| ASIGNACION_JURADO | idFase | INT | NOT NULL |
| ASIGNACION_JURADO | fechaAsignacion | DATETIME2(0) | NOT NULL |
| ASIGNACION_JURADO | idRubrica | INT | NOT NULL |
| EVALUACION | idEvaluacion | INT | NOT NULL |
| EVALUACION | idAsignacionJurado | INT | NOT NULL |
| EVALUACION | fechaInicio | DATETIME2(0) | NULL |
| EVALUACION | fechaFinalizacion | DATETIME2(0) | NULL |
| EVALUACION | comentarioGeneral | NVARCHAR(1000) | NULL |
| EVALUACION | estado | NVARCHAR(30) | NOT NULL |
| CALIFICACION_CRITERIO | idCalificacionCriterio | INT | NOT NULL |
| CALIFICACION_CRITERIO | idEvaluacion | INT | NOT NULL |
| CALIFICACION_CRITERIO | idCriterio | INT | NOT NULL |
| CALIFICACION_CRITERIO | puntaje | DECIMAL(8,2) | NOT NULL |
| CALIFICACION_CRITERIO | observacion | NVARCHAR(1000) | NULL |
| HISTORIAL_EVALUACION | idHistorialEvaluacion | INT | NOT NULL |
| HISTORIAL_EVALUACION | idEvaluacion | INT | NOT NULL |
| HISTORIAL_EVALUACION | idCriterio | INT | NULL |
| HISTORIAL_EVALUACION | idResponsable | INT | NOT NULL |
| HISTORIAL_EVALUACION | tipoCambio | NVARCHAR(50) | NOT NULL |
| HISTORIAL_EVALUACION | campoModificado | NVARCHAR(100) | NOT NULL |
| HISTORIAL_EVALUACION | valorAnterior | NVARCHAR(1000) | NULL |
| HISTORIAL_EVALUACION | valorNuevo | NVARCHAR(1000) | NULL |
| HISTORIAL_EVALUACION | fechaCambio | DATETIME2(0) | NOT NULL |
| HISTORIAL_EVALUACION | motivoCambio | NVARCHAR(1000) | NULL |
| RESULTADO | idResultado | INT | NOT NULL |
| RESULTADO | idProyecto | INT | NOT NULL |
| RESULTADO | idFase | INT | NOT NULL |
| RESULTADO | puntajeConsolidado | DECIMAL(10,4) | NOT NULL |
| RESULTADO | fechaConsolidacion | DATETIME2(0) | NOT NULL |
| RESULTADO | fechaPublicacion | DATETIME2(0) | NULL |
| RESULTADO | estado | NVARCHAR(30) | NOT NULL |

## MongoDB

Las tres raíces usan ObjectId. proyectos referencia a hackathons. evaluaciones referencia a proyectos y hackathons. La revisión de referencias complementa la validación del documento.

| Ruta | BSON | Obligatorio | Descripción |
| --- | --- | --- | --- |
| hackathons._id | objectId | True | Identificador único de raíz en MongoDB. |
| hackathons.hackathonSql | int | True | ID SQL de hackathon. |
| hackathons.versionEsquema | int | True | Revisión de la estructura documental. |
| hackathons.nombre | string | True | Nombre mostrado en su contexto. |
| hackathons.descripcion | string | True | Descripción de negocio del elemento. |
| hackathons.estado | string | True | Estado operativo del elemento. |
| hackathons.fechaInicio | string | True | Día civil ISO de inicio. |
| hackathons.fechaFin | string | True | Día civil ISO de fin. |
| hackathons.fechaRegistro | date | True | Fecha de registro en evento, como instante UTC. |
| hackathons.inscripcion | object | True | Ventana de inscripción en días civiles. |
| hackathons.inscripcion.inicio | string | True | Primer día civil de inscripción. |
| hackathons.inscripcion.fin | string | True | Último día civil de inscripción. |
| hackathons.configEquipo | object | True | Reglas de tamaño del equipo. |
| hackathons.configEquipo.minimo | int | True | Mínimo de integrantes activos. |
| hackathons.configEquipo.maximo | int | True | Máximo de integrantes activos. |
| hackathons.retos | array | True | Lista de retos. |
| hackathons.retos[].retoSql | int | True | ID SQL de reto. |
| hackathons.retos[].nombre | string | True | Nombre mostrado en su contexto. |
| hackathons.retos[].descripcion | string | True | Descripción de negocio del elemento. |
| hackathons.retos[].estado | string | True | Estado operativo del elemento. |
| hackathons.fases | array | True | Lista de fases. |
| hackathons.fases[].faseSql | int | True | ID SQL de fase. |
| hackathons.fases[].nombre | string | True | Nombre mostrado en su contexto. |
| hackathons.fases[].descripcion | string | False | Descripción de negocio del elemento. |
| hackathons.fases[].orden | int | True | Posición del elemento dentro del padre. |
| hackathons.fases[].fechaInicio | date | True | Fecha de inicio en fases, como instante UTC. |
| hackathons.fases[].fechaFin | date | True | Fecha de fin en fases, como instante UTC. |
| hackathons.fases[].estado | string | True | Estado operativo del elemento. |
| hackathons.fases[].requisitos | array | True | Lista de requisitos. |
| hackathons.fases[].requisitos[].requisitoSql | int | True | ID SQL de requisito. |
| hackathons.fases[].requisitos[].titulo | string | True | Título del requisito de la fase. |
| hackathons.fases[].requisitos[].descripcion | string | True | Descripción de negocio del elemento. |
| hackathons.fases[].requisitos[].fechaLimite | date | True | Fecha límite en requisitos, como instante UTC. |
| hackathons.fases[].requisitos[].obligatorio | bool | True | Indica si se exige el requisito. |
| hackathons.fases[].requisitos[].permiteActualizacion | bool | True | Indica si se admiten nuevas versiones. |
| hackathons.fases[].requisitos[].estado | string | True | Estado operativo del elemento. |
| hackathons.fases[].rubricas | array | True | Lista de rubricas. |
| hackathons.fases[].rubricas[].rubricaSql | int | True | ID SQL de rubrica. |
| hackathons.fases[].rubricas[].revision | int | True | Revision del bloque rubricas. |
| hackathons.fases[].rubricas[].retoSql | int | False | ID SQL de reto. |
| hackathons.fases[].rubricas[].nombre | string | True | Nombre mostrado en su contexto. |
| hackathons.fases[].rubricas[].descripcion | string | False | Descripción de negocio del elemento. |
| hackathons.fases[].rubricas[].fechaCreacion | date | True | Fecha de creación en rubricas, como instante UTC. |
| hackathons.fases[].rubricas[].estado | string | True | Estado operativo del elemento. |
| hackathons.fases[].rubricas[].criterios | array | True | Criterios y rangos de la rúbrica. |
| hackathons.fases[].rubricas[].criterios[].criterioSql | int | True | ID SQL de criterio. |
| hackathons.fases[].rubricas[].criterios[].nombre | string | True | Nombre mostrado en su contexto. |
| hackathons.fases[].rubricas[].criterios[].descripcion | string | False | Descripción de negocio del elemento. |
| hackathons.fases[].rubricas[].criterios[].ponderacion | decimal | True | Peso porcentual del criterio. |
| hackathons.fases[].rubricas[].criterios[].puntajeMinimo | decimal | True | Puntaje mínimo admisible. |
| hackathons.fases[].rubricas[].criterios[].puntajeMaximo | decimal | True | Puntaje máximo admisible. |
| hackathons.fases[].rubricas[].criterios[].orden | int | True | Posición del elemento dentro del padre. |
| hackathons.participaciones | array | True | Lista de participaciones. |
| hackathons.participaciones[].participacionSql | int | True | ID SQL de participacion. |
| hackathons.participaciones[].personaSql | int | True | ID SQL de persona. |
| hackathons.participaciones[].nombres | string | True | Nombres del bloque participaciones. |
| hackathons.participaciones[].apellidos | string | True | Apellidos del bloque participaciones. |
| hackathons.participaciones[].tipoRol | string | True | Participante, Jurado u Organizador. |
| hackathons.participaciones[].estado | string | True | Estado operativo del elemento. |
| hackathons.participaciones[].fechaRegistro | date | True | Fecha de registro en participaciones, como instante UTC. |
| proyectos._id | objectId | True | Identificador único de raíz en MongoDB. |
| proyectos.proyectoSql | int | True | ID SQL de proyecto. |
| proyectos.versionEsquema | int | True | Revisión de la estructura documental. |
| proyectos.hackathonId | objectId | True | Referencia ObjectId a hackathons._id. |
| proyectos.retoSql | int | True | ID SQL de reto. |
| proyectos.nombre | string | True | Nombre mostrado en su contexto. |
| proyectos.descripcion | string | True | Descripción de negocio del elemento. |
| proyectos.fechaRegistro | date | True | Fecha de registro en proyecto, como instante UTC. |
| proyectos.estado | string | True | Estado operativo del elemento. |
| proyectos.equipo | object | True | Equipo del bloque proyecto. |
| proyectos.equipo.equipoSql | int | True | ID SQL de equipo. |
| proyectos.equipo.nombre | string | True | Nombre mostrado en su contexto. |
| proyectos.equipo.fechaCreacion | date | True | Fecha de creación en equipo, como instante UTC. |
| proyectos.equipo.estado | string | True | Estado operativo del elemento. |
| proyectos.equipo.integrantes | array | True | Lista de integrantes. |
| proyectos.equipo.integrantes[].miembroSql | int | True | ID SQL de miembro. |
| proyectos.equipo.integrantes[].participacionSql | int | True | ID SQL de participacion. |
| proyectos.equipo.integrantes[].rolEquipo | string | False | Función del miembro dentro del equipo. |
| proyectos.equipo.integrantes[].fechaIngreso | date | True | Fecha ingreso de integrantes, como instante UTC. |
| proyectos.equipo.integrantes[].fechaSalida | date | False | Fecha salida de integrantes, como instante UTC. |
| proyectos.entregas | array | True | Grupos de entregas por requisito. |
| proyectos.entregas[].faseSql | int | True | ID SQL de fase. |
| proyectos.entregas[].requisitoSql | int | True | ID SQL de requisito. |
| proyectos.entregas[].versiones | array | True | Historial de versiones del grupo. |
| proyectos.entregas[].versiones[].entregaSql | int | True | ID SQL de entrega. |
| proyectos.entregas[].versiones[].numeroVersion | int | True | Número consecutivo de la versión. |
| proyectos.entregas[].versiones[].fechaHoraEntrega | date | True | Instante de recepción en versiones, como instante UTC. |
| proyectos.entregas[].versiones[].estado | string | True | Estado operativo del elemento. |
| proyectos.entregas[].versiones[].excepcion | object | False | Motivo y autorización de la versión. |
| proyectos.entregas[].versiones[].excepcion.motivo | string | True | Justificación de la excepción. |
| proyectos.entregas[].versiones[].excepcion.autorizadoPorParticipacionSql | int | True | ID SQL de autorizado por participacion. |
| proyectos.entregas[].versiones[].excepcion.fechaAutorizacion | date | True | Fecha autorizacion de excepcion, como instante UTC. |
| proyectos.entregas[].versiones[].recursos | array | True | Lista de recursos. |
| proyectos.entregas[].versiones[].recursos[].recursoSql | int | True | ID SQL de recurso. |
| proyectos.entregas[].versiones[].recursos[].nombre | string | True | Nombre mostrado en su contexto. |
| proyectos.entregas[].versiones[].recursos[].tipoRecurso | string | True | Categoría del recurso de entrega. |
| proyectos.entregas[].versiones[].recursos[].ubicacion | string | True | Enlace al recurso sin binarios. |
| proyectos.entregas[].versiones[].recursos[].descripcion | string | False | Descripción de negocio del elemento. |
| proyectos.entregas[].versiones[].recursos[].fechaRegistro | date | True | Fecha de registro en recursos, como instante UTC. |
| proyectos.resultados | array | True | Lista de resultados. |
| proyectos.resultados[].resultadoSql | int | True | ID SQL de resultado. |
| proyectos.resultados[].faseSql | int | True | ID SQL de fase. |
| proyectos.resultados[].puntajeConsolidado | decimal | True | Valor registrado para el proyecto y la fase. |
| proyectos.resultados[].fechaConsolidacion | date | True | Fecha de consolidación en resultados, como instante UTC. |
| proyectos.resultados[].fechaPublicacion | date | False | Fecha de publicación en resultados, como instante UTC. |
| proyectos.resultados[].estado | string | True | Estado operativo del elemento. |
| evaluaciones._id | objectId | True | Identificador único de raíz en MongoDB. |
| evaluaciones.asignacionSql | int | True | ID SQL de asignacion. |
| evaluaciones.versionEsquema | int | True | Revisión de la estructura documental. |
| evaluaciones.proyectoId | objectId | True | Referencia ObjectId a proyectos._id. |
| evaluaciones.hackathonId | objectId | True | Referencia ObjectId a hackathons._id. Debe coincidir con el evento del proyecto. |
| evaluaciones.faseSql | int | True | ID SQL de fase. |
| evaluaciones.juradoParticipacionSql | int | True | ID SQL de jurado participacion. |
| evaluaciones.fechaAsignacion | date | True | Fecha de asignación en asignación, como instante UTC. |
| evaluaciones.rubricaAplicada | object | True | Instantánea de criterios y ponderaciones aplicados. |
| evaluaciones.rubricaAplicada.rubricaSql | int | True | ID SQL de rubrica. |
| evaluaciones.rubricaAplicada.revision | int | True | Revision del bloque rubricaAplicada. |
| evaluaciones.rubricaAplicada.retoSql | int | False | ID SQL de reto. |
| evaluaciones.rubricaAplicada.nombre | string | True | Nombre mostrado en su contexto. |
| evaluaciones.rubricaAplicada.criterios | array | True | Criterios y rangos de la rúbrica. |
| evaluaciones.rubricaAplicada.criterios[].criterioSql | int | True | ID SQL de criterio. Se resuelve en la instantánea. |
| evaluaciones.rubricaAplicada.criterios[].nombre | string | True | Nombre mostrado en su contexto. |
| evaluaciones.rubricaAplicada.criterios[].descripcion | string | False | Descripción de negocio del elemento. |
| evaluaciones.rubricaAplicada.criterios[].orden | int | True | Posición del elemento dentro del padre. |
| evaluaciones.rubricaAplicada.criterios[].ponderacion | decimal | True | Peso porcentual del criterio. |
| evaluaciones.rubricaAplicada.criterios[].puntajeMinimo | decimal | True | Puntaje mínimo admisible. |
| evaluaciones.rubricaAplicada.criterios[].puntajeMaximo | decimal | True | Puntaje máximo admisible. |
| evaluaciones.evaluacion | object | False | Evaluación opcional de la asignación. |
| evaluaciones.evaluacion.evaluacionSql | int | True | ID SQL de evaluacion. |
| evaluaciones.evaluacion.estado | string | True | Estado operativo del elemento. |
| evaluaciones.evaluacion.fechaInicio | date | False | Fecha de inicio en evaluacion, como instante UTC. |
| evaluaciones.evaluacion.fechaFinalizacion | date | False | Fecha de cierre en evaluacion, como instante UTC. |
| evaluaciones.evaluacion.comentarioGeneral | string | False | Comentario general del jurado. |
| evaluaciones.evaluacion.calificaciones | array | True | Calificaciones registradas por criterio. |
| evaluaciones.evaluacion.calificaciones[].calificacionSql | int | True | ID SQL de calificacion. |
| evaluaciones.evaluacion.calificaciones[].criterioSql | int | True | ID SQL de criterio. Se resuelve en la instantánea. |
| evaluaciones.evaluacion.calificaciones[].puntaje | decimal | True | Puntaje otorgado al criterio. |
| evaluaciones.evaluacion.calificaciones[].observacion | string | False | Observación sobre el puntaje otorgado. |
| evaluaciones.evaluacion.historial | array | True | Cambios de calificación o estado. |
| evaluaciones.evaluacion.historial[].historialSql | int | True | ID SQL de historial. |
| evaluaciones.evaluacion.historial[].criterioSql | int | False | ID SQL de criterio. Se resuelve en la instantánea. |
| evaluaciones.evaluacion.historial[].responsableParticipacionSql | int | True | ID SQL de responsable participacion. |
| evaluaciones.evaluacion.historial[].tipoCambio | string | True | Categoría del cambio de historial. |
| evaluaciones.evaluacion.historial[].campoModificado | string | True | Campo afectado por el cambio. |
| evaluaciones.evaluacion.historial[].valorAnterior | string | False | Valor previo preservado como texto. |
| evaluaciones.evaluacion.historial[].valorNuevo | string | False | Valor posterior preservado como texto. |
| evaluaciones.evaluacion.historial[].fechaCambio | date | True | Fecha cambio de historial, como instante UTC. |
| evaluaciones.evaluacion.historial[].motivoCambio | string | False | Justificación del cambio, cuando consta. |
