HH.verify = function verify(batch, expected = null) {
  const {check, same, scaled} = HH;
  const {hackathons:H, proyectos:P, evaluaciones:E} = batch;
  const expectedCounts = {
    hackathons:3, proyectos:5, asignaciones:14, retos:5, fases:6, requisitos:7,
    rubricas:6, criterios:12, participaciones:19, personas:18, equipos:5, integrantes:10,
    grupos:7, versiones:9, recursos:16, resultados:6, evaluaciones:14, calificaciones:25,
    historial:7, snapshots:14, criteriosSnapshot:28
  };
  const counts = {hackathons:H.length, proyectos:P.length, asignaciones:E.length};
  const seen = new Map();
  function inc(name, n = 1) { counts[name] = (counts[name] || 0) + n; }
  function unique(scope, key) {
    if (!seen.has(scope)) seen.set(scope,new Set());
    check(!seen.get(scope).has(key), "Clave duplicada en " + scope + ": " + key);
    seen.get(scope).add(key);
  }
  function requireRow(list, key, value) {
    const selected = list.filter(row => row[key] === value);
    check(selected.length === 1, "Referencia no resuelta: " + key + "=" + value);
    return selected[0];
  }
  function chronological(...dates) {
    const present = dates.filter(v => v !== undefined);
    check(present.every((v,i) => i === 0 || v >= present[i-1]), "Cronología incoherente: " + present.join(", "));
  }
  function civil(value) {
    const parsed = new Date(value + "T00:00:00Z");
    check(Number.isFinite(+parsed) && parsed.toISOString().slice(0,10) === value, "Día civil inválido: " + value);
  }
  const people = new Set();
  for (const h of H) {
    unique("hackathonSql",h.hackathonSql);
    unique("hackathons._id",h._id);
    [h.fechaInicio,h.fechaFin,h.inscripcion.inicio,h.inscripcion.fin].forEach(civil);
    chronological(h.fechaInicio,h.fechaFin);
    chronological(h.inscripcion.inicio,h.inscripcion.fin);
    check(h.configEquipo.minimo <= h.configEquipo.maximo,"Tamaño de equipo incoherente");
    for (const r of h.retos) { inc("retos"); unique("retoSql",r.retoSql); unique("reto/nombre/"+h._id,r.nombre); }
    for (const part of h.participaciones) {
      inc("participaciones"); people.add(part.personaSql);
      unique("participacionSql",part.participacionSql);
      unique("persona/rol/"+h._id,JSON.stringify([part.personaSql,part.tipoRol]));
    }
    for (const f of h.fases) {
      inc("fases"); unique("faseSql",f.faseSql); unique("fase/orden/"+h._id,f.orden);
      chronological(f.fechaInicio,f.fechaFin);
      for (const r of f.requisitos) {
        inc("requisitos"); unique("requisitoSql",r.requisitoSql); unique("requisito/título/"+f.faseSql,r.titulo);
      }
      for (const r of f.rubricas) {
        inc("rubricas"); unique("rubricaSql",r.rubricaSql);
        if (r.retoSql !== undefined) requireRow(h.retos,"retoSql",r.retoSql);
        let total = 0n;
        for (const c of r.criterios) {
          inc("criterios"); unique("criterioSql",c.criterioSql); unique("criterio/orden/"+r.rubricaSql,c.orden);
          check(scaled(c.puntajeMinimo,2) <= scaled(c.puntajeMaximo,2),"Rango de criterio incoherente");
          total += scaled(c.ponderacion,2);
        }
        check(total === 10000n,"Las ponderaciones no suman 100: " + r.rubricaSql);
      }
    }
  }
  counts.personas = people.size;
  let late = 0;
  for (const p of P) {
    unique("proyectoSql",p.proyectoSql); unique("proyectos._id",p._id);
    const h = requireRow(H,"_id",p.hackathonId);
    requireRow(h.retos,"retoSql",p.retoSql);
    inc("equipos"); unique("equipoSql",p.equipo.equipoSql);
    chronological(p.equipo.fechaCreacion,p.fechaRegistro);
    for (const m of p.equipo.integrantes) {
      inc("integrantes"); unique("miembroSql",m.miembroSql);
      unique("participación/equipo/"+p.equipo.equipoSql,m.participacionSql);
      check(requireRow(h.participaciones,"participacionSql",m.participacionSql).tipoRol === "Participante","Integrante sin rol Participante");
      chronological(p.equipo.fechaCreacion,m.fechaIngreso,m.fechaSalida);
    }
    for (const group of p.entregas) {
      inc("grupos"); unique("requisito/proyecto/"+p.proyectoSql,group.requisitoSql);
      const phase = requireRow(h.fases,"faseSql",group.faseSql);
      const requirement = requireRow(phase.requisitos,"requisitoSql",group.requisitoSql);
      const versions = [...group.versiones].sort((a,b)=>a.numeroVersion-b.numeroVersion);
      check(versions.length === 1 || requirement.permiteActualizacion,"Versiones adicionales sin permiso");
      chronological(...versions.map(v=>v.fechaHoraEntrega));
      for (const [i,v] of versions.entries()) {
        inc("versiones"); unique("entregaSql",v.entregaSql);
        check(v.numeroVersion === i+1 && (i === versions.length-1 ? v.estado !== "Sustituida" : v.estado === "Sustituida"),
          "Secuencia o estado de versión incoherente");
        chronological(p.fechaRegistro,v.fechaHoraEntrega);
        if (v.fechaHoraEntrega > requirement.fechaLimite) {
          check(!!v.excepcion,"Entrega tardía sin excepción");
          late++;
        }
        if (v.excepcion) {
          const org = requireRow(h.participaciones,"participacionSql",v.excepcion.autorizadoPorParticipacionSql);
          check(org.tipoRol === "Organizador" && v.excepcion.motivo.trim(),"Excepción sin organizador o motivo");
          chronological(org.fechaRegistro,v.excepcion.fechaAutorizacion,v.fechaHoraEntrega);
        }
        for (const r of v.recursos) { inc("recursos"); unique("recursoSql",r.recursoSql); chronological(v.fechaHoraEntrega,r.fechaRegistro); }
      }
    }
  }
  check(late === 1,"Se esperaba exactamente la entrega tardía autorizada del lote");
  const finished = new Map();
  const results = [];
  for (const a of E) {
    unique("asignacionSql",a.asignacionSql); unique("evaluaciones._id",a._id);
    unique("asignación proyecto/fase/jurado",JSON.stringify([a.proyectoId,a.faseSql,a.juradoParticipacionSql]));
    const p = requireRow(P,"_id",a.proyectoId);
    const h = requireRow(H,"_id",a.hackathonId);
    check(h._id === p.hackathonId,"Evento de evaluación distinto al del proyecto");
    const jury = requireRow(h.participaciones,"participacionSql",a.juradoParticipacionSql);
    check(jury.tipoRol === "Jurado","Asignación a un rol distinto de Jurado");
    const phase = requireRow(h.fases,"faseSql",a.faseSql);
    const snapshot = a.rubricaAplicada;
    const rubric = requireRow(phase.rubricas,"rubricaSql",snapshot.rubricaSql);
    check(rubric.retoSql === undefined || rubric.retoSql === p.retoSql,"Rúbrica incompatible con el reto");
    check(["rubricaSql","revision","retoSql","nombre"].every(k=>rubric[k]===snapshot[k]) &&
      same(rubric.criterios,snapshot.criterios),"Instantánea distinta del catálogo del corte");
    inc("snapshots"); inc("criteriosSnapshot",snapshot.criterios.length);
    chronological(jury.fechaRegistro,a.fechaAsignacion);
    chronological(p.fechaRegistro,a.fechaAsignacion);
    const e = a.evaluacion;
    if (!e) continue;
    inc("evaluaciones"); unique("evaluacionSql",e.evaluacionSql);
    chronological(a.fechaAsignacion,e.fechaInicio,e.fechaFinalizacion);
    check((e.estado === "Finalizada" && e.fechaInicio && e.fechaFinalizacion) ||
      (e.estado === "En curso" && e.fechaInicio && !e.fechaFinalizacion) ||
      (e.estado === "Pendiente" && !e.fechaInicio && !e.fechaFinalizacion && !e.calificaciones.length && !e.historial.length),
      "Estado y fechas de evaluación incoherentes");
    let total = 0n;
    for (const c of e.calificaciones) {
      inc("calificaciones"); unique("calificacionSql",c.calificacionSql);
      unique("criterio/evaluación/"+e.evaluacionSql,c.criterioSql);
      const spec = requireRow(snapshot.criterios,"criterioSql",c.criterioSql);
      const score = scaled(c.puntaje,2);
      check(score >= scaled(spec.puntajeMinimo,2) && score <= scaled(spec.puntajeMaximo,2),"Puntaje fuera de criterio");
      total += score * scaled(spec.ponderacion,2);
    }
    for (const change of e.historial) {
      inc("historial"); unique("historialSql",change.historialSql);
      if (change.criterioSql !== undefined) requireRow(snapshot.criterios,"criterioSql",change.criterioSql);
      const responsible = requireRow(h.participaciones,"participacionSql",change.responsableParticipacionSql);
      check(responsible.participacionSql === jury.participacionSql || responsible.tipoRol === "Organizador","Responsable fuera del contexto autorizado");
      chronological(e.fechaInicio,change.fechaCambio,e.fechaFinalizacion);
    }
    if (e.estado === "Finalizada") {
      check(e.calificaciones.length === snapshot.criterios.length,"Evaluación cerrada incompleta");
      const key = p._id + "/" + a.faseSql;
      if (!finished.has(key)) finished.set(key,[]);
      finished.get(key).push([total,e.fechaFinalizacion]);
    }
  }
  for (const p of P) {
    const h = requireRow(H,"_id",p.hackathonId);
    for (const r of p.resultados) {
      inc("resultados"); unique("resultadoSql",r.resultadoSql); unique("resultado/fase/"+p.proyectoSql,r.faseSql);
      requireRow(h.fases,"faseSql",r.faseSql);
      const reviews = finished.get(p._id + "/" + r.faseSql) || [];
      check(reviews.length === 2,"Resultado sin sus dos evaluaciones finalizadas");
      for (const [,date] of reviews) chronological(date,r.fechaConsolidacion,r.fechaPublicacion);
      const denominator = 100n * BigInt(reviews.length);
      const numerator = reviews.reduce((sum,[total])=>sum+total,0n);
      const calculated = (numerator + denominator / 2n) / denominator;
      check(calculated === scaled(r.puntajeConsolidado,4),"Resultado recalculado difiere: " + r.resultadoSql);
      results.push({resultadoSql:r.resultadoSql, puntaje:r.puntajeConsolidado});
    }
  }
  check(same(counts,expectedCounts),"Conteos inesperados: " + JSON.stringify(counts));
  if (expected) {
    for (const name of HH.names) {
      const key = list => [...list].sort((a,b)=>a._id.localeCompare(b._id));
      check(same(key(batch[name]),key(expected[name])),"Valores distintos del lote SQL conciliado: " + name);
    }
  }
  return {counts,late,results};
};

