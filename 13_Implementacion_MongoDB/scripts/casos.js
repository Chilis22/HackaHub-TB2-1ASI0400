HH.cases = [
  ["hackathons","válido",0,()=>{}],
  ["proyectos","válido",0,()=>{}],
  ["evaluaciones","válido sin evaluación",0,d=>{delete d.evaluacion;}],
  ["hackathons","obligatorio ausente",121,d=>{delete d.nombre;}],
  ["proyectos","ObjectId sustituido por string",121,d=>{d.hackathonId=d.hackathonId.$oid;}],
  ["evaluaciones","int32 sustituido por long",121,d=>{d.faseSql={$numberLong:d.faseSql.$numberInt};}],
  ["hackathons","subdocumento sin mínimo",121,d=>{delete d.configEquipo.minimo;}],
  ["proyectos","arreglo de documentos con cadena",121,d=>{d.equipo.integrantes.push("inválido");}],
  ["hackathons","mínimo fuera de rango",121,d=>{d.configEquipo.minimo={$numberInt:"0"};}],
  ["hackathons","rol fuera del dominio",121,d=>{d.participaciones[0].tipoRol="Invitado";}],
  ["proyectos","versión requerida ausente en grupo",121,d=>{d.entregas[0].versiones=[];}],
  ["evaluaciones","null explícito en evaluación",121,d=>{d.evaluacion=null;}],
  ["hackathons","identificador SQL duplicado",11000,(d, original)=>{d.hackathonSql=original.hackathonSql;}],
  ["proyectos","identificador de equipo duplicado",11000,(d, original)=>{d.equipo.equipoSql=original.equipo.equipoSql;}],
  ["evaluaciones","identificador de evaluación duplicado",11000,(d, original)=>{d.evaluacion.evaluacionSql=original.evaluacion.evaluacionSql;}]
];
HH.testDocument = (name, original, oid, sequence) => {
  const candidate = HH.clone(original);
  candidate._id = {$oid:oid};
  const uniqueInt = {$numberInt:String(-2147483648 + sequence)};
  if (name === "hackathons") candidate.hackathonSql = uniqueInt;
  if (name === "proyectos") {
    candidate.proyectoSql = uniqueInt;
    candidate.equipo.equipoSql = uniqueInt;
  }
  if (name === "evaluaciones") {
    candidate.asignacionSql = uniqueInt;
    candidate.juradoParticipacionSql = uniqueInt;
    candidate.evaluacion.evaluacionSql = uniqueInt;
  }
  return candidate;
};
HH.testMissingReference = lot => {
  const broken = HH.plain(HH.clone(lot));
  broken.proyectos[0].hackathonId = "ffffffffffffffffffffffff";
  let detected = false;
  try { HH.verify(broken); }
  catch (error) { detected = error.message === "Referencia no resuelta: _id=ffffffffffffffffffffffff"; }
  HH.check(detected,"El verificador no detectó la referencia inexistente esperada");
};

