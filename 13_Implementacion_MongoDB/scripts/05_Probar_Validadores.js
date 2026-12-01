load("scripts/comun.js");
load("scripts/integridad.js");
load("scripts/casos.js");
(() => {
  const database = HH.session("PROBAR_VALIDADORES_4B");
  const validators = HH.read("validadores/validadores.json");
  const indexes = HH.read("validadores/indices.json");
  const lot = HH.read("datos/lote_bson.ejson");
  HH.configured(database,validators,indexes);
  const preflight = HH.assertSubset(database,lot,validators);
  HH.check(HH.names.every(name=>preflight[name].length===0),"Ejecutar sobre el lote íntegro aprobado.");
  HH.testMissingReference(lot);
  for (const [i,[name,label,expected,mutate]] of HH.cases.entries()) {
    const collection = database.getCollection(name);
    const id = ObjectId();
    const original = lot[name][0];
    const test = HH.testDocument(name,original,id.toHexString(),i);
    mutate(test,original);
    HH.check(collection.findOne({_id:id}) === null,"Identificador de prueba ya existente");
    let actual = 0;
    let inserted = false;
    try {
      try {
        const result = collection.insertOne(HH.native(test));
        HH.check(result.acknowledged,"Resultado de escritura incierto");
        inserted = true;
      } catch (error) {
        if (error.code !== 121 && error.code !== 11000) {
          print("Revisar individualmente el ObjectId de prueba " + id.toHexString());
          throw error;
        }
        actual = error.code;
      }
      HH.check(actual === expected,name + " / " + label + ": esperado " + expected + ", obtenido " + actual);
      print(name + " / " + label + ": " + actual);
    } finally {
      if (inserted) {
        const deleted = collection.deleteOne({_id:id});
        HH.check(deleted.acknowledged && deleted.deletedCount === 1,"Revisar ObjectId de prueba " + id.toHexString());
      }
    }
  }
  const after = HH.assertSubset(database,lot,validators);
  HH.check(HH.names.every(name=>after[name].length===0),"El lote cambió tras las pruebas");
  print("15 pruebas de servidor y una comprobación de referencia en memoria. Lote original íntegro.");
})();

