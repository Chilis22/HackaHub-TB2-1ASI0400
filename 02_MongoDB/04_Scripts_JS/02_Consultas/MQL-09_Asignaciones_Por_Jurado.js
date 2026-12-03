// Asignaciones por jurado, evento y fase.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.evaluaciones.aggregate([
    { $group: {
        _id: {
            hackathonId: "$hackathonId",
            faseSql: "$faseSql",
            juradoParticipacionSql: "$juradoParticipacionSql"
        },
        asignaciones: { $sum: 1 }
    } },
    { $lookup: {
        from: "hackathons", localField: "_id.hackathonId", foreignField: "_id", as: "evento"
    } },
    { $unwind: "$evento" },
    { $project: {
        _id: 0, hackathonId: "$_id.hackathonId", evento: "$evento.nombre", faseSql: "$_id.faseSql",
        juradoParticipacionSql: "$_id.juradoParticipacionSql", asignaciones: 1
    } },
    { $sort: { evento: 1, faseSql: 1, juradoParticipacionSql: 1 } }
]).toArray());
