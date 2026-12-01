(() => {
  if (db.getName() !== "hackahub_tb2") throw Error("Destino incorrecto");
  const admin = db.getSiblingDB("admin");
  const listed = admin.runCommand({listDatabases:1,nameOnly:true});
  if (listed.ok !== 1) throw Error("No se pudo verificar el inventario de bases");
  const test = db.getSiblingDB("hackahub_tb2_prueba");
  const names = ["evaluaciones","hackathons","proyectos"];
  const sha = require("crypto").createHash;
  const canonical = value => EJSON.stringify(value,{relaxed:false});
  const hash = value => sha("sha256").update(canonical(value)).digest("hex");
  const emit = value => print(EJSON.stringify(value,null,2,{relaxed:false}));
  function snapshot(database) {
    const infos = database.getCollectionInfos().sort((a,b)=>a.name.localeCompare(b.name));
    if (JSON.stringify(infos.map(i=>i.name)) !== JSON.stringify(names)) throw Error("Inventario inesperado en "+database.getName());
    return infos.map(info => {
      const coll = database.getCollection(info.name);
      const docs = coll.find().sort({_id:1}).toArray();
      const indexes = coll.getIndexes().sort((a,b)=>a.name.localeCompare(b.name));
      const sizes = coll.aggregate([{$project:{bytes:{$bsonSize:"$$ROOT"}}},{$sort:{_id:1}}]).toArray();
      return {name:info.name,count:docs.length,documentsSHA256:hash(docs),
        validatorSHA256:hash(info.options),indexesSHA256:hash(indexes),
        sizeSHA256:hash(sizes),maxBson:Math.max(...sizes.map(r=>Number(r.bytes)))};
    });
  }
  switch (process.env.HH_OBSERVACION) {
    case "preflight": {
      const hello = admin.runCommand({hello:1});
      const definitiveExists = listed.databases.some(d=>d.name==="hackahub_tb2");
      const collections = db.getCollectionInfos().map(i=>i.name);
      if (db.version()!=="8.0.34" || hello.setName || hello.msg==="isdbgrid" || definitiveExists || collections.length)
        throw Error("Preflight rechazado: versión, modo o existencia de base definitiva");
      emit({version:db.version(),standalone:true,definitivaExiste:definitiveExists,colecciones:collections,prueba:snapshot(test)});
      break;
    }
    case "comparar":
      emit({prueba:snapshot(test),definitiva:snapshot(db)});
      break;
    case "colecciones":
      emit(db.getCollectionInfos().map(({name,type})=>({name,type,count:db.getCollection(name).countDocuments({})})));
      break;
    case "validadores":
      emit(db.getCollectionInfos().map(({name,options})=>({name,options})));
      break;
    case "indices":
      emit(names.map(name=>({name,indices:db.getCollection(name).getIndexes()})));
      break;
    default: throw Error("Observación no admitida");
  }
})();

