// Resultados consolidados por proyecto y fase.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.proyectos.aggregate([
    { $unwind: "$resultados" },
    { $project: {
        _id: 0, proyecto: "$nombre", resultadoSql: "$resultados.resultadoSql", faseSql: "$resultados.faseSql",
        puntajeConsolidado: "$resultados.puntajeConsolidado", estado: "$resultados.estado"
    } },
    { $sort: { resultadoSql: 1 } }
]).toArray());
