// Entregas con versiones sustituidas.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.proyectos.aggregate([
    { $unwind: "$entregas" },
    { $unwind: "$entregas.versiones" },
    { $match: { "entregas.versiones.estado": "Sustituida" } },
    { $project: {
        _id: 0, proyecto: "$nombre", faseSql: "$entregas.faseSql", requisitoSql: "$entregas.requisitoSql",
        numeroVersion: "$entregas.versiones.numeroVersion",
        fechaHoraEntrega: "$entregas.versiones.fechaHoraEntrega", estado: "$entregas.versiones.estado"
    } }
]).toArray());
