// Requisitos obligatorios actualizables.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.hackathons.aggregate([
    { $unwind: "$fases" },
    { $unwind: "$fases.requisitos" },
    { $match: { "fases.requisitos.obligatorio": true, "fases.requisitos.permiteActualizacion": true } },
    { $project: {
        _id: 0, evento: "$nombre", fase: "$fases.nombre",
        requisitoSql: "$fases.requisitos.requisitoSql", titulo: "$fases.requisitos.titulo"
    } }
]).toArray());
