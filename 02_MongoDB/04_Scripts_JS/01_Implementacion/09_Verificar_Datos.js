// Consultar el estado de la implementación académica.
db = db.getSiblingDB("hackahub_tb2_academica");

print("Colecciones");
printjson(db.getCollectionNames());

print("hackathons | Total de documentos");
printjson(db.hackathons.countDocuments({}));
print("hackathons | Documento de ejemplo");
printjson(db.hackathons.findOne());
print("hackathons | Índices");
printjson(db.hackathons.getIndexes());
print("hackathons | Validador y opciones de la colección");
printjson(db.getCollectionInfos({name: "hackathons"}));

print("proyectos | Total de documentos");
printjson(db.proyectos.countDocuments({}));
print("proyectos | Documento de ejemplo");
printjson(db.proyectos.findOne());
print("proyectos | Índices");
printjson(db.proyectos.getIndexes());
print("proyectos | Validador y opciones de la colección");
printjson(db.getCollectionInfos({name: "proyectos"}));

print("evaluaciones | Total de documentos");
printjson(db.evaluaciones.countDocuments({}));
print("evaluaciones | Documento de ejemplo");
printjson(db.evaluaciones.findOne());
print("evaluaciones | Índices");
printjson(db.evaluaciones.getIndexes());
print("evaluaciones | Validador y opciones de la colección");
printjson(db.getCollectionInfos({name: "evaluaciones"}));
