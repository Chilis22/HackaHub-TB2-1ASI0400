// Entregas con excepciones autorizadas.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.proyectos.aggregate([
    { $unwind: "$entregas" },
    { $unwind: "$entregas.versiones" },
    { $match: { "entregas.versiones.excepcion": { $exists: true } } },
    { $project: {
        _id: 0, proyecto: "$nombre", faseSql: "$entregas.faseSql", requisitoSql: "$entregas.requisitoSql",
        numeroVersion: "$entregas.versiones.numeroVersion", excepcion: "$entregas.versiones.excepcion"
    } }
]).toArray());
