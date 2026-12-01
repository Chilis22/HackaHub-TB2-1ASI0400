load("scripts/comun.js");
load("scripts/integridad.js");
(() => {
  const database = HH.session();
  const validators = HH.read("validadores/validadores.json");
  const indexes = HH.read("validadores/indices.json");
  const expected = HH.read("datos/lote_bson.ejson");
  HH.configured(database,validators,indexes);
  const actual = {};
  for (const name of HH.names) {
    const collection = database.getCollection(name);
    HH.check(collection.countDocuments({$nor:[validators[name]]}) === 0, "Documentos fuera del validador: " + name);
    actual[name] = collection.find().toArray().map(HH.comparable);
    const sizes = collection.aggregate([{$project:{bytes:{$bsonSize:"$$ROOT"}}}]).toArray();
    HH.check(sizes.length === actual[name].length, "Conteo de tamaños inesperado: " + name);
    for (const row of sizes) HH.check(Number(row.bytes) < 8*1024*1024, "Umbral operativo BSON de 8 MiB: " + row._id);
    print(name + " máximo BSON: " + Math.max(0,...sizes.map(row=>Number(row.bytes))) + " bytes");
  }
  printjson(HH.verify(actual,HH.plain(expected)));
})();

