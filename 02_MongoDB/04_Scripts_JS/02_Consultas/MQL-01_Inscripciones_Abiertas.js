// Hackathons con inscripciones abiertas.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.hackathons.find(
    {
        estado: "Inscripciones abiertas",
        "inscripcion.inicio": { $lte: "2026-11-27" },
        "inscripcion.fin": { $gte: "2026-11-27" }
    },
    { _id: 0, nombre: 1, estado: 1, inscripcion: 1, fechaInicio: 1, fechaFin: 1 }
).toArray());
