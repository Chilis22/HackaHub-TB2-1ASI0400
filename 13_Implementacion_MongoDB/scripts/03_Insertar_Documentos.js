load("scripts/comun.js");
load("scripts/integridad.js");
(() => {
  const database = HH.session("INSERTAR_LOTE_4B");
  const validators = HH.read("validadores/validadores.json");
  const indexes = HH.read("validadores/indices.json");
  const lot = HH.read("datos/lote_bson.ejson");
  HH.configured(database, validators, indexes);
  for (const name of HH.names) for (const doc of lot[name]) HH.schemaCheck(doc,validators[name].$jsonSchema,name);
  HH.verify(HH.plain(lot));
  const missing = HH.assertSubset(database, lot, validators);
  const present = HH.names.some(name=>missing[name].length !== lot[name].length);
  if (present) {
    HH.check(process.env.HACKAHUB_TB2_REANUDAR === "LOTE_VERIFICADO_4B",
      "Ya hay documentos del lote. Revisión y autorización de reanudación requeridas.");
  }
  for (const name of HH.names) {
    if (!missing[name].length) continue;
    const result = database.getCollection(name).insertMany(missing[name].map(HH.native),{ordered:true});
    HH.check(result.acknowledged && Object.keys(result.insertedIds).length === missing[name].length,
      "Inserción parcial en " + name + ". Detener y revisar.");
  }
  const after = HH.assertSubset(database,lot,validators);
  HH.check(HH.names.every(name=>after[name].length===0), "Lote incompleto");
  print("Lote conciliado. Ejecutar 04 para la revisión de integridad.");
})();

