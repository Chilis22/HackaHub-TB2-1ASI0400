var HH = (() => {
  const names = ["hackathons", "proyectos", "evaluaciones"];
  const target = "hackahub_tb2_prueba";
  const clone = value => JSON.parse(JSON.stringify(value));
  const read = path => JSON.parse(require("fs").readFileSync(path, "utf8"));
  function check(test, message) {
    if (!test) throw new Error(message);
  }
  function session(token) {
    check(db.getName() === target, "Base rechazada. Seleccionar explícitamente " + target);
    if (token) check(process.env.HACKAHUB_TB2_AUTORIZACION === token, "Escritura deshabilitada. Falta autorización explícita de esta operación.");
    return db;
  }
  function same(a, b) {
    if (a === null || b === null || typeof a !== "object" || typeof b !== "object") return a === b;
    if (Array.isArray(a) !== Array.isArray(b)) return false;
    const keys = Object.keys(a);
    return keys.length === Object.keys(b).length && keys.every(k => Object.hasOwn(b, k) && same(a[k], b[k]));
  }
  function configured(database, validators, indexes) {
    const infos = database.getCollectionInfos();
    check(same(infos.map(i => i.name).sort(), [...names].sort()), "Conjunto de colecciones inesperado");
    for (const info of infos) {
      const options = info.options;
      check(info.type === "collection" && options.validationLevel === "strict" &&
        options.validationAction === "error" && same(options.validator, validators[info.name]),
        "Validador o configuración no coincide: " + info.name);
      if (!indexes) continue;
      const actual = database.getCollection(info.name).getIndexes();
      const expected = indexes[info.name];
      check(actual.length === expected.length + 1 && actual.some(i => i.name === "_id_"), "Cantidad de índices: " + info.name);
      for (const [name, key, options] of expected) {
        const item = actual.find(i => i.name === name);
        check(item && JSON.stringify(item.key) === JSON.stringify(key) &&
          !!item.unique === !!options.unique && !item.sparse && !item.hidden &&
          same(item.partialFilterExpression, options.partialFilterExpression), "Índice inesperado: " + name);
      }
    }
  }
  function native(value) {
    if (Array.isArray(value)) return value.map(native);
    if (!value || typeof value !== "object") return value;
    if (Object.hasOwn(value, "$oid")) return ObjectId(value.$oid);
    if (Object.hasOwn(value, "$numberInt")) return NumberInt(value.$numberInt);
    if (Object.hasOwn(value, "$numberLong")) return NumberLong(value.$numberLong);
    if (Object.hasOwn(value, "$numberDecimal")) return NumberDecimal(value.$numberDecimal);
    if (Object.hasOwn(value, "$date")) return ISODate(value.$date);
    return Object.fromEntries(Object.entries(value).map(([k, v]) => [k, native(v)]));
  }
  function plain(value) {
    if (Array.isArray(value)) return value.map(plain);
    if (!value || typeof value !== "object") return value;
    if (Object.hasOwn(value, "$oid")) return value.$oid;
    if (Object.hasOwn(value, "$numberInt")) return Number(value.$numberInt);
    if (Object.hasOwn(value, "$numberDecimal")) return value.$numberDecimal;
    if (Object.hasOwn(value, "$date")) return typeof value.$date === "string" ?
      new Date(value.$date).toISOString() : new Date(Number(value.$date.$numberLong)).toISOString();
    return Object.fromEntries(Object.entries(value).map(([k, v]) => [k, plain(v)]));
  }
  const comparable = doc => plain(EJSON.serialize(doc, {relaxed:false}));
  function assertSubset(database, expected, validators) {
    const missing = {};
    for (const name of names) {
      const collection = database.getCollection(name);
      check(collection.countDocuments({$nor:[validators[name]]}) === 0, "BSON fuera del validador: " + name);
      const known = new Map(expected[name].map(doc => [doc._id.$oid, plain(doc)]));
      for (const doc of collection.find().toArray()) {
        const normalized = comparable(doc);
        check(known.has(normalized._id) && same(known.get(normalized._id), normalized),
          "Documento inesperado o divergente en " + name + ": " + normalized._id);
        known.delete(normalized._id);
      }
      missing[name] = expected[name].filter(doc => known.has(doc._id.$oid));
    }
    return missing;
  }
  function scaled(text, scale) {
    check(typeof text === "string" && /^-?\d+(\.\d+)?$/.test(text), "Decimal no finito o sin forma fija: " + text);
    const [whole, fraction = ""] = text.replace(/^-/, "").split(".");
    check(fraction.length === scale, "Escala decimal inesperada: " + text);
    return (text.startsWith("-") ? -1n : 1n) * BigInt(whole + fraction);
  }
  function schemaCheck(doc, spec, path) {
    const keys = {objectId:"$oid", int:"$numberInt", decimal:"$numberDecimal", date:"$date"};
    const type = spec.bsonType;
    let value = doc;
    let valid;
    if (keys[type]) {
      valid = doc && typeof doc === "object" && Object.keys(doc).length === 1 && typeof doc[keys[type]] === "string";
      if (valid) value = doc[keys[type]];
      if (valid && type === "objectId") valid = /^[a-f0-9]{24}$/.test(value);
      if (valid && type === "int") valid = /^-?(0|[1-9]\d*)$/.test(value) && Number(value) >= -2147483648 && Number(value) <= 2147483647;
      if (valid && type === "date") valid = /^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z$/.test(value) &&
        Number.isFinite(Date.parse(value)) && new Date(value).toISOString().replace(".000Z","Z") === value;
    } else if (type === "array") valid = Array.isArray(doc);
    else if (type === "object") valid = doc && typeof doc === "object" && !Array.isArray(doc);
    else valid = typeof doc === (type === "bool" ? "boolean" : type);
    check(valid, path + ": tipo esperado " + type);
    if (type === "object") {
      for (const key of spec.required) check(Object.hasOwn(doc,key), path + ": falta " + key);
      for (const [key, v] of Object.entries(doc)) {
        check(Object.hasOwn(spec.properties,key), path + ": campo inesperado " + key);
        schemaCheck(v, spec.properties[key], path + "." + key);
      }
    }
    if (type === "array") {
      check(doc.length >= (spec.minItems || 0), path + ": arreglo sin elementos requeridos");
      doc.forEach((v,i) => schemaCheck(v,spec.items,path + "[" + i + "]"));
    }
    if (type === "string") {
      check(doc.length >= (spec.minLength || 0) && doc.length <= (spec.maxLength ?? Infinity), path + ": longitud UTF-16");
      if (spec.pattern) check(new RegExp(spec.pattern).test(doc), path + ": patrón");
      if (spec.enum) check(spec.enum.includes(doc), path + ": dominio");
    }
    if (type === "decimal") {
      const scale = path.endsWith(".puntajeConsolidado") ? 4 : 2;
      const maxDigits = path.endsWith(".ponderacion") ? 5 : scale === 4 ? 10 : 8;
      scaled(value,scale);
      check(value.replace(/[-.]/g,"").length <= maxDigits, path + ": precisión SQL");
    }
    if (spec.minimum !== undefined) check(Number(value) >= spec.minimum, path + ": mínimo");
  }
  return {names, target, clone, read, check, session, same, configured, native, plain, comparable, assertSubset, scaled, schemaCheck};
})();

