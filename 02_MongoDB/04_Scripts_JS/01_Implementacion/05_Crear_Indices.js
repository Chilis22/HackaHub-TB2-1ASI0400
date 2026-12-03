// Crear los nueve índices adicionales del modelo.
db = db.getSiblingDB("hackahub_tb2_academica");

// Reconciliación y búsqueda de evento por clave SQL
printjson(db.hackathons.createIndex({
    "hackathonSql": 1
}, {
    "name": "uq_hackathon_sql",
    "unique": true
}));

// Listado de eventos por estado y apertura de inscripción
printjson(db.hackathons.createIndex({
    "estado": 1,
    "inscripcion.inicio": 1
}, {
    "name": "ix_estado_inicio"
}));

// Expediente por clave SQL
printjson(db.proyectos.createIndex({
    "proyectoSql": 1
}, {
    "name": "uq_proyecto_sql",
    "unique": true
}));

// Un expediente por equipo
printjson(db.proyectos.createIndex({
    "equipo.equipoSql": 1
}, {
    "name": "uq_equipo_sql",
    "unique": true
}));

// Proyectos de un evento filtrados por estado
printjson(db.proyectos.createIndex({
    "hackathonId": 1,
    "estado": 1
}, {
    "name": "ix_evento_estado"
}));

// Asignación por clave SQL
printjson(db.evaluaciones.createIndex({
    "asignacionSql": 1
}, {
    "name": "uq_asignacion_sql",
    "unique": true
}));

// Asignación única y búsqueda por proyecto y fase
printjson(db.evaluaciones.createIndex({
    "proyectoId": 1,
    "faseSql": 1,
    "juradoParticipacionSql": 1
}, {
    "name": "uq_proyecto_fase_jurado",
    "unique": true
}));

// Exige un identificador SQL único entre evaluaciones cuyo identificador es int32.
printjson(db.evaluaciones.createIndex({
    "evaluacion.evaluacionSql": 1
}, {
    "name": "uq_evaluacion_sql",
    "unique": true,
    "partialFilterExpression": {
        "evaluacion.evaluacionSql": {
            "$type": "int"
        }
    }
}));

// Bandeja de jurado por evento y estado
printjson(db.evaluaciones.createIndex({
    "hackathonId": 1,
    "juradoParticipacionSql": 1,
    "evaluacion.estado": 1
}, {
    "name": "ix_evento_jurado_estado"
}));
