// Proyectos y sus hackathons.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.proyectos.aggregate([
    { $lookup: {
        from: "hackathons", localField: "hackathonId", foreignField: "_id", as: "evento"
    } },
    { $unwind: "$evento" },
    { $project: { _id: 0, proyecto: "$nombre", equipo: "$equipo.nombre", hackathon: "$evento.nombre" } }
]).toArray());
