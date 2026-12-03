// Insertar el lote aprobado de hackathons.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.hackathons.insertMany([
    {
        "hackathonSql": NumberInt("1"),
        "nombre": "Laboratorio de Agua 2026",
        "descripcion": "Encuentro ficticio de innovación aplicada. Laboratorio de Agua.",
        "estado": "Finalizada",
        "fechaInicio": "2026-04-22",
        "fechaFin": "2026-04-30",
        "fechaRegistro": ISODate("2026-03-10T14:00:00Z"),
        "_id": ObjectId("78cb5ef2341c0e0406cb2506"),
        "versionEsquema": NumberInt("1"),
        "inscripcion": {
            "inicio": "2026-03-15",
            "fin": "2026-04-20"
        },
        "configEquipo": {
            "minimo": NumberInt("2"),
            "maximo": NumberInt("4")
        },
        "retos": [
            {
                "retoSql": NumberInt("1"),
                "nombre": "Ahorro hídrico",
                "descripcion": "Proponer una solución para ahorro hídrico.",
                "estado": "Cerrado"
            },
            {
                "retoSql": NumberInt("2"),
                "nombre": "Monitoreo de cuencas",
                "descripcion": "Proponer una solución para monitoreo de cuencas.",
                "estado": "Cerrado"
            }
        ],
        "fases": [
            {
                "faseSql": NumberInt("1"),
                "nombre": "Prototipo",
                "descripcion": "Iteración inicial",
                "orden": NumberInt("1"),
                "fechaInicio": ISODate("2026-04-22T14:00:00Z"),
                "fechaFin": ISODate("2026-04-26T01:00:00Z"),
                "estado": "Cerrada",
                "requisitos": [
                    {
                        "requisitoSql": NumberInt("1"),
                        "titulo": "Evidencia técnica",
                        "descripcion": "Prototipo y ficha técnica",
                        "fechaLimite": ISODate("2026-04-24T22:00:00Z"),
                        "obligatorio": true,
                        "permiteActualizacion": true,
                        "estado": "Cerrado"
                    }
                ],
                "rubricas": [
                    {
                        "rubricaSql": NumberInt("1"),
                        "nombre": "Calidad de prototipo",
                        "descripcion": "Escala de 0 a 100 por criterio",
                        "fechaCreacion": ISODate("2026-03-18T14:00:00Z"),
                        "estado": "Vigente",
                        "revision": NumberInt("1"),
                        "criterios": [
                            {
                                "criterioSql": NumberInt("1"),
                                "nombre": "Solidez técnica",
                                "orden": NumberInt("1"),
                                "ponderacion": NumberDecimal("60.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            },
                            {
                                "criterioSql": NumberInt("2"),
                                "nombre": "Impacto",
                                "orden": NumberInt("2"),
                                "ponderacion": NumberDecimal("40.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            }
                        ]
                    }
                ]
            },
            {
                "faseSql": NumberInt("2"),
                "nombre": "Demostración",
                "descripcion": "Validación final",
                "orden": NumberInt("2"),
                "fechaInicio": ISODate("2026-04-26T14:00:00Z"),
                "fechaFin": ISODate("2026-05-01T01:00:00Z"),
                "estado": "Cerrada",
                "requisitos": [
                    {
                        "requisitoSql": NumberInt("2"),
                        "titulo": "Evidencia técnica",
                        "descripcion": "Demostración y documentación",
                        "fechaLimite": ISODate("2026-04-29T22:00:00Z"),
                        "obligatorio": true,
                        "permiteActualizacion": false,
                        "estado": "Cerrado"
                    }
                ],
                "rubricas": [
                    {
                        "rubricaSql": NumberInt("2"),
                        "nombre": "Calidad de demostración",
                        "descripcion": "Escala de 0 a 100 por criterio",
                        "fechaCreacion": ISODate("2026-03-18T14:00:00Z"),
                        "estado": "Vigente",
                        "revision": NumberInt("1"),
                        "criterios": [
                            {
                                "criterioSql": NumberInt("3"),
                                "nombre": "Solidez técnica",
                                "orden": NumberInt("1"),
                                "ponderacion": NumberDecimal("60.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            },
                            {
                                "criterioSql": NumberInt("4"),
                                "nombre": "Impacto",
                                "orden": NumberInt("2"),
                                "ponderacion": NumberDecimal("40.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            }
                        ]
                    }
                ]
            }
        ],
        "participaciones": [
            {
                "participacionSql": NumberInt("1"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-03-16T14:00:00Z"),
                "personaSql": NumberInt("1"),
                "nombres": "Ámbar",
                "apellidos": "Perfil Sintético 1"
            },
            {
                "participacionSql": NumberInt("2"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-03-16T14:00:00Z"),
                "personaSql": NumberInt("2"),
                "nombres": "Bruma",
                "apellidos": "Perfil Sintético 2"
            },
            {
                "participacionSql": NumberInt("3"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-03-16T14:00:00Z"),
                "personaSql": NumberInt("3"),
                "nombres": "Cobalto",
                "apellidos": "Perfil Sintético 3"
            },
            {
                "participacionSql": NumberInt("4"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-03-16T14:00:00Z"),
                "personaSql": NumberInt("4"),
                "nombres": "Duna",
                "apellidos": "Perfil Sintético 4"
            },
            {
                "participacionSql": NumberInt("5"),
                "tipoRol": "Jurado",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-03-16T14:00:00Z"),
                "personaSql": NumberInt("11"),
                "nombres": "Kuarzo",
                "apellidos": "Perfil Sintético 11"
            },
            {
                "participacionSql": NumberInt("6"),
                "tipoRol": "Jurado",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-03-16T14:00:00Z"),
                "personaSql": NumberInt("12"),
                "nombres": "Lumen",
                "apellidos": "Perfil Sintético 12"
            },
            {
                "participacionSql": NumberInt("7"),
                "tipoRol": "Organizador",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-03-16T14:00:00Z"),
                "personaSql": NumberInt("13"),
                "nombres": "Marea",
                "apellidos": "Perfil Sintético 13"
            },
            {
                "participacionSql": NumberInt("8"),
                "tipoRol": "Participante",
                "estado": "Retirada",
                "fechaRegistro": ISODate("2026-03-16T14:00:00Z"),
                "personaSql": NumberInt("18"),
                "nombres": "Savia",
                "apellidos": "Perfil Sintético 18"
            }
        ]
    },

    {
        "hackathonSql": NumberInt("2"),
        "nombre": "Ciudades Accesibles 2026",
        "descripcion": "Encuentro ficticio de innovación aplicada. Ciudades Accesibles.",
        "estado": "En curso",
        "fechaInicio": "2026-11-22",
        "fechaFin": "2026-11-30",
        "fechaRegistro": ISODate("2026-10-10T14:00:00Z"),
        "_id": ObjectId("c5544739bf85ef5adbffbebe"),
        "versionEsquema": NumberInt("1"),
        "inscripcion": {
            "inicio": "2026-10-15",
            "fin": "2026-11-20"
        },
        "configEquipo": {
            "minimo": NumberInt("2"),
            "maximo": NumberInt("4")
        },
        "retos": [
            {
                "retoSql": NumberInt("3"),
                "nombre": "Movilidad accesible",
                "descripcion": "Proponer una solución para movilidad accesible.",
                "estado": "Activo"
            },
            {
                "retoSql": NumberInt("4"),
                "nombre": "Señalización inclusiva",
                "descripcion": "Proponer una solución para señalización inclusiva.",
                "estado": "Activo"
            }
        ],
        "fases": [
            {
                "faseSql": NumberInt("3"),
                "nombre": "Prototipo",
                "descripcion": "Iteración inicial",
                "orden": NumberInt("1"),
                "fechaInicio": ISODate("2026-11-22T14:00:00Z"),
                "fechaFin": ISODate("2026-11-26T01:00:00Z"),
                "estado": "Cerrada",
                "requisitos": [
                    {
                        "requisitoSql": NumberInt("3"),
                        "titulo": "Evidencia técnica",
                        "descripcion": "Prototipo y ficha técnica",
                        "fechaLimite": ISODate("2026-11-24T22:00:00Z"),
                        "obligatorio": true,
                        "permiteActualizacion": true,
                        "estado": "Cerrado"
                    }
                ],
                "rubricas": [
                    {
                        "rubricaSql": NumberInt("3"),
                        "nombre": "Calidad de prototipo",
                        "descripcion": "Escala de 0 a 100 por criterio",
                        "fechaCreacion": ISODate("2026-10-18T14:00:00Z"),
                        "estado": "Vigente",
                        "revision": NumberInt("1"),
                        "criterios": [
                            {
                                "criterioSql": NumberInt("5"),
                                "nombre": "Solidez técnica",
                                "orden": NumberInt("1"),
                                "ponderacion": NumberDecimal("60.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            },
                            {
                                "criterioSql": NumberInt("6"),
                                "nombre": "Impacto",
                                "orden": NumberInt("2"),
                                "ponderacion": NumberDecimal("40.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            }
                        ]
                    }
                ]
            },
            {
                "faseSql": NumberInt("4"),
                "nombre": "Demostración",
                "descripcion": "Validación final",
                "orden": NumberInt("2"),
                "fechaInicio": ISODate("2026-11-26T14:00:00Z"),
                "fechaFin": ISODate("2026-12-01T01:00:00Z"),
                "estado": "En curso",
                "requisitos": [
                    {
                        "requisitoSql": NumberInt("4"),
                        "titulo": "Evidencia técnica",
                        "descripcion": "Demostración y documentación",
                        "fechaLimite": ISODate("2026-11-29T22:00:00Z"),
                        "obligatorio": true,
                        "permiteActualizacion": false,
                        "estado": "Abierto"
                    },
                    {
                        "requisitoSql": NumberInt("5"),
                        "titulo": "Anexo de accesibilidad",
                        "descripcion": "Lista voluntaria de pruebas",
                        "fechaLimite": ISODate("2026-11-29T22:00:00Z"),
                        "obligatorio": false,
                        "permiteActualizacion": false,
                        "estado": "Abierto"
                    }
                ],
                "rubricas": [
                    {
                        "rubricaSql": NumberInt("4"),
                        "retoSql": NumberInt("3"),
                        "nombre": "Calidad de demostración",
                        "descripcion": "Escala de 0 a 100 por criterio",
                        "fechaCreacion": ISODate("2026-10-18T14:00:00Z"),
                        "estado": "Vigente",
                        "revision": NumberInt("1"),
                        "criterios": [
                            {
                                "criterioSql": NumberInt("7"),
                                "nombre": "Solidez técnica",
                                "orden": NumberInt("1"),
                                "ponderacion": NumberDecimal("60.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            },
                            {
                                "criterioSql": NumberInt("8"),
                                "nombre": "Impacto",
                                "orden": NumberInt("2"),
                                "ponderacion": NumberDecimal("40.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            }
                        ]
                    }
                ]
            }
        ],
        "participaciones": [
            {
                "participacionSql": NumberInt("9"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-10-16T14:00:00Z"),
                "personaSql": NumberInt("5"),
                "nombres": "Eco",
                "apellidos": "Perfil Sintético 5"
            },
            {
                "participacionSql": NumberInt("10"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-10-16T14:00:00Z"),
                "personaSql": NumberInt("6"),
                "nombres": "Faro",
                "apellidos": "Perfil Sintético 6"
            },
            {
                "participacionSql": NumberInt("11"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-10-16T14:00:00Z"),
                "personaSql": NumberInt("7"),
                "nombres": "Grafito",
                "apellidos": "Perfil Sintético 7"
            },
            {
                "participacionSql": NumberInt("12"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-10-16T14:00:00Z"),
                "personaSql": NumberInt("8"),
                "nombres": "Helio",
                "apellidos": "Perfil Sintético 8"
            },
            {
                "participacionSql": NumberInt("13"),
                "tipoRol": "Jurado",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-10-16T14:00:00Z"),
                "personaSql": NumberInt("11"),
                "nombres": "Kuarzo",
                "apellidos": "Perfil Sintético 11"
            },
            {
                "participacionSql": NumberInt("14"),
                "tipoRol": "Jurado",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-10-16T14:00:00Z"),
                "personaSql": NumberInt("14"),
                "nombres": "Nimbo",
                "apellidos": "Perfil Sintético 14"
            },
            {
                "participacionSql": NumberInt("15"),
                "tipoRol": "Organizador",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-10-16T14:00:00Z"),
                "personaSql": NumberInt("15"),
                "nombres": "Ópalo",
                "apellidos": "Perfil Sintético 15"
            }
        ]
    },

    {
        "hackathonSql": NumberInt("3"),
        "nombre": "Energía Circular 2026",
        "descripcion": "Encuentro ficticio de innovación aplicada. Energía Circular.",
        "estado": "Inscripciones abiertas",
        "fechaInicio": "2026-12-22",
        "fechaFin": "2026-12-30",
        "fechaRegistro": ISODate("2026-11-10T14:00:00Z"),
        "_id": ObjectId("39732d6dea28be97c1d9cbc1"),
        "versionEsquema": NumberInt("1"),
        "inscripcion": {
            "inicio": "2026-11-15",
            "fin": "2026-12-20"
        },
        "configEquipo": {
            "minimo": NumberInt("2"),
            "maximo": NumberInt("4")
        },
        "retos": [
            {
                "retoSql": NumberInt("5"),
                "nombre": "Eficiencia comunitaria",
                "descripcion": "Proponer una solución para eficiencia comunitaria.",
                "estado": "Activo"
            }
        ],
        "fases": [
            {
                "faseSql": NumberInt("5"),
                "nombre": "Prototipo",
                "descripcion": "Iteración inicial",
                "orden": NumberInt("1"),
                "fechaInicio": ISODate("2026-12-22T14:00:00Z"),
                "fechaFin": ISODate("2026-12-26T01:00:00Z"),
                "estado": "Programada",
                "requisitos": [
                    {
                        "requisitoSql": NumberInt("6"),
                        "titulo": "Evidencia técnica",
                        "descripcion": "Prototipo y ficha técnica",
                        "fechaLimite": ISODate("2026-12-24T22:00:00Z"),
                        "obligatorio": true,
                        "permiteActualizacion": true,
                        "estado": "Programado"
                    }
                ],
                "rubricas": [
                    {
                        "rubricaSql": NumberInt("5"),
                        "nombre": "Calidad de prototipo",
                        "descripcion": "Escala de 0 a 100 por criterio",
                        "fechaCreacion": ISODate("2026-11-18T14:00:00Z"),
                        "estado": "Borrador",
                        "revision": NumberInt("1"),
                        "criterios": [
                            {
                                "criterioSql": NumberInt("9"),
                                "nombre": "Solidez técnica",
                                "orden": NumberInt("1"),
                                "ponderacion": NumberDecimal("60.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            },
                            {
                                "criterioSql": NumberInt("10"),
                                "nombre": "Impacto",
                                "orden": NumberInt("2"),
                                "ponderacion": NumberDecimal("40.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            }
                        ]
                    }
                ]
            },
            {
                "faseSql": NumberInt("6"),
                "nombre": "Demostración",
                "descripcion": "Validación final",
                "orden": NumberInt("2"),
                "fechaInicio": ISODate("2026-12-26T14:00:00Z"),
                "fechaFin": ISODate("2026-12-31T01:00:00Z"),
                "estado": "Programada",
                "requisitos": [
                    {
                        "requisitoSql": NumberInt("7"),
                        "titulo": "Evidencia técnica",
                        "descripcion": "Demostración y documentación",
                        "fechaLimite": ISODate("2026-12-29T22:00:00Z"),
                        "obligatorio": true,
                        "permiteActualizacion": false,
                        "estado": "Programado"
                    }
                ],
                "rubricas": [
                    {
                        "rubricaSql": NumberInt("6"),
                        "nombre": "Calidad de demostración",
                        "descripcion": "Escala de 0 a 100 por criterio",
                        "fechaCreacion": ISODate("2026-11-18T14:00:00Z"),
                        "estado": "Borrador",
                        "revision": NumberInt("1"),
                        "criterios": [
                            {
                                "criterioSql": NumberInt("11"),
                                "nombre": "Solidez técnica",
                                "orden": NumberInt("1"),
                                "ponderacion": NumberDecimal("60.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            },
                            {
                                "criterioSql": NumberInt("12"),
                                "nombre": "Impacto",
                                "orden": NumberInt("2"),
                                "ponderacion": NumberDecimal("40.00"),
                                "puntajeMinimo": NumberDecimal("0.00"),
                                "puntajeMaximo": NumberDecimal("100.00")
                            }
                        ]
                    }
                ]
            }
        ],
        "participaciones": [
            {
                "participacionSql": NumberInt("16"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-11-16T14:00:00Z"),
                "personaSql": NumberInt("9"),
                "nombres": "Índigo",
                "apellidos": "Perfil Sintético 9"
            },
            {
                "participacionSql": NumberInt("17"),
                "tipoRol": "Participante",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-11-16T14:00:00Z"),
                "personaSql": NumberInt("10"),
                "nombres": "Jade",
                "apellidos": "Perfil Sintético 10"
            },
            {
                "participacionSql": NumberInt("18"),
                "tipoRol": "Jurado",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-11-16T14:00:00Z"),
                "personaSql": NumberInt("16"),
                "nombres": "Prisma",
                "apellidos": "Perfil Sintético 16"
            },
            {
                "participacionSql": NumberInt("19"),
                "tipoRol": "Organizador",
                "estado": "Activa",
                "fechaRegistro": ISODate("2026-11-16T14:00:00Z"),
                "personaSql": NumberInt("17"),
                "nombres": "Rocío",
                "apellidos": "Perfil Sintético 17"
            }
        ]
    }
]));
