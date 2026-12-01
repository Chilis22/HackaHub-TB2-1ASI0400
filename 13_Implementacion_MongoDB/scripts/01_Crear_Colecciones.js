load("scripts/comun.js");
(() => {
  const database = HH.session("CREAR_COLECCIONES_4B");
  const validators = HH.read("validadores/validadores.json");
  HH.check(database.getCollectionInfos().length === 0, "La base ya tiene colecciones. Revisar antes de seguir.");
  for (const name of HH.names) {
    const result = database.createCollection(name, {
      validator: validators[name], validationLevel: "strict", validationAction: "error"
    });
    HH.check(result.ok === 1, "No se pudo crear " + name);
  }
  HH.configured(database, validators);
  print("Tres colecciones creadas y verificadas.");
})();

