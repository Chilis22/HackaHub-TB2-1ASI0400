(() => {
  try {
    if (db.getName() !== "hackahub_tb2_prueba") throw Error("Base incorrecta");
    const user = process.env.MONGO_INITDB_ROOT_USERNAME;
    const password = process.env.MONGO_INITDB_ROOT_PASSWORD;
    if (!user || !password) throw Error("Variables de autenticación ausentes");
    const auth = db.getSiblingDB("admin").auth(user,password);
    if (auth !== 1 && auth?.ok !== 1) throw Error("Autenticación rechazada");
  } catch (_) {
    throw Error("La preparación de la sesión autenticada falló");
  }
  const entry = process.env.HH_ENTRY;
  if (!/^(observador\.js|scripts\/0[1-5]_[A-Za-z_]+\.js)$/.test(entry || "")) throw Error("Punto de entrada inválido");
  load(entry);
})();

