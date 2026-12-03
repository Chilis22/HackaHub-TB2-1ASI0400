// Crear las tres colecciones del modelo.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.createCollection("hackathons"));
printjson(db.createCollection("proyectos"));
printjson(db.createCollection("evaluaciones"));
