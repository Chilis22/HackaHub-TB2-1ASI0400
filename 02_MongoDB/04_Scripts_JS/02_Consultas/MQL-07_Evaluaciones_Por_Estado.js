// Cantidad de evaluaciones por estado.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.evaluaciones.aggregate([
    { $match: { "evaluacion.estado": { $exists: true } } },
    { $group: { _id: "$evaluacion.estado", cantidad: { $sum: 1 } } },
    { $sort: { cantidad: -1, _id: 1 } },
    { $project: { _id: 0, estado: "$_id", cantidad: 1 } }
]).toArray());
