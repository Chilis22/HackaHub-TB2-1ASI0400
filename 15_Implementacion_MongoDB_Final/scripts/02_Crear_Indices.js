load("scripts/comun.js");
(() => {
  const database = HH.session("CREAR_INDICES_4C");
  const validators = HH.read("validadores/validadores.json");
  const indexes = HH.read("validadores/indices.json");
  HH.configured(database, validators);
  for (const name of HH.names) {
    const collection = database.getCollection(name);
    HH.check(collection.countDocuments({}) === 0, name + ": existen documentos");
    HH.check(HH.same(collection.getIndexes().map(i=>i.name),["_id_"]), name + ": existen índices adicionales");
  }
  for (const name of HH.names) {
    const collection = database.getCollection(name);
    for (const [indexName, key, options] of indexes[name]) {
      HH.check(collection.createIndex(key,{...options,name:indexName}) === indexName, "Fallo de índice " + indexName);
    }
  }
  HH.configured(database, validators, indexes);
  print("Nueve índices adicionales verificados.");
})();

