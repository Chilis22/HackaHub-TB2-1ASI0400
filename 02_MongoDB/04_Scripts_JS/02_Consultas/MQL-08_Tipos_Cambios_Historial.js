// Distribución de cambios históricos.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.evaluaciones.aggregate([
    { $unwind: "$evaluacion.historial" },
    { $group: { _id: "$evaluacion.historial.tipoCambio", cantidad: { $sum: 1 } } },
    { $sort: { _id: 1 } },
    { $project: { _id: 0, tipoCambio: "$_id", cantidad: 1 } }
]).toArray());
