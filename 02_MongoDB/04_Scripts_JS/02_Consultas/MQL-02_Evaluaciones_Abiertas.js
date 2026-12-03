// Evaluaciones pendientes y en curso.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.evaluaciones.find(
    { "evaluacion.estado": { $in: ["Pendiente", "En curso"] } },
    { _id: 0, asignacionSql: 1, proyectoId: 1, faseSql: 1, juradoParticipacionSql: 1, "evaluacion.estado": 1 }
).sort({ asignacionSql: 1 }).toArray());
