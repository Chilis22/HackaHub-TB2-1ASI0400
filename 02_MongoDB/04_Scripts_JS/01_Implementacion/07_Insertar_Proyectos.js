// Insertar el lote aprobado de proyectos.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.proyectos.insertMany([
    {
        "proyectoSql": NumberInt("1"),
        "retoSql": NumberInt("1"),
        "nombre": "Pulso Hídrico",
        "descripcion": "Propuesta del equipo ficticio Nube Azul.",
        "fechaRegistro": ISODate("2026-04-19T14:00:00Z"),
        "estado": "Finalizado",
        "_id": ObjectId("a882afe519865632fd2ef401"),
        "versionEsquema": NumberInt("1"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "equipo": {
            "equipoSql": NumberInt("1"),
            "nombre": "Nube Azul",
            "fechaCreacion": ISODate("2026-04-18T14:00:00Z"),
            "estado": "Cerrado",
            "integrantes": [
                {
                    "miembroSql": NumberInt("1"),
                    "participacionSql": NumberInt("1"),
                    "rolEquipo": "Coordinación",
                    "fechaIngreso": ISODate("2026-04-18T15:00:00Z")
                },
                {
                    "miembroSql": NumberInt("2"),
                    "participacionSql": NumberInt("2"),
                    "rolEquipo": "Desarrollo",
                    "fechaIngreso": ISODate("2026-04-18T15:00:00Z")
                }
            ]
        },
        "entregas": [
            {
                "faseSql": NumberInt("1"),
                "requisitoSql": NumberInt("1"),
                "versiones": [
                    {
                        "entregaSql": NumberInt("1"),
                        "numeroVersion": NumberInt("1"),
                        "fechaHoraEntrega": ISODate("2026-04-23T17:00:00Z"),
                        "estado": "Sustituida",
                        "recursos": [
                            {
                                "recursoSql": NumberInt("1"),
                                "nombre": "Ficha técnica",
                                "tipoRecurso": "Documento",
                                "ubicacion": "https://recursos.hackahub.example/h1/p1/f1/v1/documento",
                                "fechaRegistro": ISODate("2026-04-23T17:00:00Z")
                            }
                        ]
                    },
                    {
                        "entregaSql": NumberInt("2"),
                        "numeroVersion": NumberInt("2"),
                        "fechaHoraEntrega": ISODate("2026-04-24T17:00:00Z"),
                        "estado": "Validada",
                        "recursos": [
                            {
                                "recursoSql": NumberInt("2"),
                                "nombre": "Ficha técnica",
                                "tipoRecurso": "Documento",
                                "ubicacion": "https://recursos.hackahub.example/h1/p1/f1/v2/documento",
                                "fechaRegistro": ISODate("2026-04-24T17:00:00Z")
                            },
                            {
                                "recursoSql": NumberInt("3"),
                                "nombre": "Demostración grabada",
                                "tipoRecurso": "Video",
                                "ubicacion": "https://recursos.hackahub.example/h1/p1/f1/v2/video",
                                "fechaRegistro": ISODate("2026-04-24T17:00:00Z")
                            }
                        ]
                    }
                ]
            },
            {
                "faseSql": NumberInt("2"),
                "requisitoSql": NumberInt("2"),
                "versiones": [
                    {
                        "entregaSql": NumberInt("3"),
                        "numeroVersion": NumberInt("1"),
                        "fechaHoraEntrega": ISODate("2026-04-27T17:00:00Z"),
                        "estado": "Validada",
                        "recursos": [
                            {
                                "recursoSql": NumberInt("4"),
                                "nombre": "Ficha técnica",
                                "tipoRecurso": "Documento",
                                "ubicacion": "https://recursos.hackahub.example/h1/p1/f2/v1/documento",
                                "fechaRegistro": ISODate("2026-04-27T17:00:00Z")
                            },
                            {
                                "recursoSql": NumberInt("5"),
                                "nombre": "Demostración grabada",
                                "tipoRecurso": "Video",
                                "ubicacion": "https://recursos.hackahub.example/h1/p1/f2/v1/video",
                                "fechaRegistro": ISODate("2026-04-27T17:00:00Z")
                            }
                        ]
                    }
                ]
            }
        ],
        "resultados": [
            {
                "resultadoSql": NumberInt("1"),
                "faseSql": NumberInt("1"),
                "puntajeConsolidado": NumberDecimal("80.2000"),
                "fechaConsolidacion": ISODate("2026-04-25T23:00:00Z"),
                "fechaPublicacion": ISODate("2026-04-26T00:00:00Z"),
                "estado": "Publicado"
            },
            {
                "resultadoSql": NumberInt("2"),
                "faseSql": NumberInt("2"),
                "puntajeConsolidado": NumberDecimal("83.2000"),
                "fechaConsolidacion": ISODate("2026-04-30T23:00:00Z"),
                "fechaPublicacion": ISODate("2026-05-01T00:00:00Z"),
                "estado": "Publicado"
            }
        ]
    },

    {
        "proyectoSql": NumberInt("2"),
        "retoSql": NumberInt("2"),
        "nombre": "Mapa de Cuenca",
        "descripcion": "Propuesta del equipo ficticio Río Claro.",
        "fechaRegistro": ISODate("2026-04-19T14:00:00Z"),
        "estado": "Finalizado",
        "_id": ObjectId("1351cffbf64f87d53de763bb"),
        "versionEsquema": NumberInt("1"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "equipo": {
            "equipoSql": NumberInt("2"),
            "nombre": "Río Claro",
            "fechaCreacion": ISODate("2026-04-18T14:00:00Z"),
            "estado": "Cerrado",
            "integrantes": [
                {
                    "miembroSql": NumberInt("3"),
                    "participacionSql": NumberInt("3"),
                    "rolEquipo": "Coordinación",
                    "fechaIngreso": ISODate("2026-04-18T15:00:00Z")
                },
                {
                    "miembroSql": NumberInt("4"),
                    "participacionSql": NumberInt("4"),
                    "rolEquipo": "Desarrollo",
                    "fechaIngreso": ISODate("2026-04-18T15:00:00Z")
                }
            ]
        },
        "entregas": [
            {
                "faseSql": NumberInt("1"),
                "requisitoSql": NumberInt("1"),
                "versiones": [
                    {
                        "entregaSql": NumberInt("4"),
                        "numeroVersion": NumberInt("1"),
                        "fechaHoraEntrega": ISODate("2026-04-23T17:00:00Z"),
                        "estado": "Validada",
                        "recursos": [
                            {
                                "recursoSql": NumberInt("6"),
                                "nombre": "Ficha técnica",
                                "tipoRecurso": "Documento",
                                "ubicacion": "https://recursos.hackahub.example/h1/p2/f1/v1/documento",
                                "fechaRegistro": ISODate("2026-04-23T17:00:00Z")
                            },
                            {
                                "recursoSql": NumberInt("7"),
                                "nombre": "Demostración grabada",
                                "tipoRecurso": "Video",
                                "ubicacion": "https://recursos.hackahub.example/h1/p2/f1/v1/video",
                                "fechaRegistro": ISODate("2026-04-23T17:00:00Z")
                            }
                        ]
                    }
                ]
            },
            {
                "faseSql": NumberInt("2"),
                "requisitoSql": NumberInt("2"),
                "versiones": [
                    {
                        "entregaSql": NumberInt("5"),
                        "numeroVersion": NumberInt("1"),
                        "fechaHoraEntrega": ISODate("2026-04-30T15:00:00Z"),
                        "estado": "Validada",
                        "excepcion": {
                            "motivo": "Interrupción del entorno ficticio de demostración",
                            "autorizadoPorParticipacionSql": NumberInt("7"),
                            "fechaAutorizacion": ISODate("2026-04-29T23:00:00Z")
                        },
                        "recursos": [
                            {
                                "recursoSql": NumberInt("8"),
                                "nombre": "Ficha técnica",
                                "tipoRecurso": "Documento",
                                "ubicacion": "https://recursos.hackahub.example/h1/p2/f2/v1/documento",
                                "fechaRegistro": ISODate("2026-04-30T15:00:00Z")
                            },
                            {
                                "recursoSql": NumberInt("9"),
                                "nombre": "Demostración grabada",
                                "tipoRecurso": "Video",
                                "ubicacion": "https://recursos.hackahub.example/h1/p2/f2/v1/video",
                                "fechaRegistro": ISODate("2026-04-30T15:00:00Z")
                            }
                        ]
                    }
                ]
            }
        ],
        "resultados": [
            {
                "resultadoSql": NumberInt("3"),
                "faseSql": NumberInt("1"),
                "puntajeConsolidado": NumberDecimal("76.2000"),
                "fechaConsolidacion": ISODate("2026-04-25T23:00:00Z"),
                "fechaPublicacion": ISODate("2026-04-26T00:00:00Z"),
                "estado": "Publicado"
            },
            {
                "resultadoSql": NumberInt("4"),
                "faseSql": NumberInt("2"),
                "puntajeConsolidado": NumberDecimal("79.2000"),
                "fechaConsolidacion": ISODate("2026-04-30T23:00:00Z"),
                "fechaPublicacion": ISODate("2026-05-01T00:00:00Z"),
                "estado": "Publicado"
            }
        ]
    },

    {
        "proyectoSql": NumberInt("3"),
        "retoSql": NumberInt("3"),
        "nombre": "Ruta Incluyente",
        "descripcion": "Propuesta del equipo ficticio Vía Abierta.",
        "fechaRegistro": ISODate("2026-11-19T14:00:00Z"),
        "estado": "En desarrollo",
        "_id": ObjectId("a07c182df16d0d6afe1d6e7c"),
        "versionEsquema": NumberInt("1"),
        "hackathonId": ObjectId("c5544739bf85ef5adbffbebe"),
        "equipo": {
            "equipoSql": NumberInt("3"),
            "nombre": "Vía Abierta",
            "fechaCreacion": ISODate("2026-11-18T14:00:00Z"),
            "estado": "Activo",
            "integrantes": [
                {
                    "miembroSql": NumberInt("5"),
                    "participacionSql": NumberInt("9"),
                    "rolEquipo": "Coordinación",
                    "fechaIngreso": ISODate("2026-11-18T15:00:00Z")
                },
                {
                    "miembroSql": NumberInt("6"),
                    "participacionSql": NumberInt("10"),
                    "rolEquipo": "Desarrollo",
                    "fechaIngreso": ISODate("2026-11-18T15:00:00Z")
                }
            ]
        },
        "entregas": [
            {
                "faseSql": NumberInt("3"),
                "requisitoSql": NumberInt("3"),
                "versiones": [
                    {
                        "entregaSql": NumberInt("6"),
                        "numeroVersion": NumberInt("1"),
                        "fechaHoraEntrega": ISODate("2026-11-23T17:00:00Z"),
                        "estado": "Sustituida",
                        "recursos": [
                            {
                                "recursoSql": NumberInt("10"),
                                "nombre": "Ficha técnica",
                                "tipoRecurso": "Documento",
                                "ubicacion": "https://recursos.hackahub.example/h2/p1/f1/v1/documento",
                                "fechaRegistro": ISODate("2026-11-23T17:00:00Z")
                            }
                        ]
                    },
                    {
                        "entregaSql": NumberInt("7"),
                        "numeroVersion": NumberInt("2"),
                        "fechaHoraEntrega": ISODate("2026-11-24T17:00:00Z"),
                        "estado": "Validada",
                        "recursos": [
                            {
                                "recursoSql": NumberInt("11"),
                                "nombre": "Ficha técnica",
                                "tipoRecurso": "Documento",
                                "ubicacion": "https://recursos.hackahub.example/h2/p1/f1/v2/documento",
                                "fechaRegistro": ISODate("2026-11-24T17:00:00Z")
                            },
                            {
                                "recursoSql": NumberInt("12"),
                                "nombre": "Demostración grabada",
                                "tipoRecurso": "Video",
                                "ubicacion": "https://recursos.hackahub.example/h2/p1/f1/v2/video",
                                "fechaRegistro": ISODate("2026-11-24T17:00:00Z")
                            }
                        ]
                    }
                ]
            },
            {
                "faseSql": NumberInt("4"),
                "requisitoSql": NumberInt("4"),
                "versiones": [
                    {
                        "entregaSql": NumberInt("8"),
                        "numeroVersion": NumberInt("1"),
                        "fechaHoraEntrega": ISODate("2026-11-27T17:00:00Z"),
                        "estado": "Recibida",
                        "recursos": [
                            {
                                "recursoSql": NumberInt("13"),
                                "nombre": "Ficha técnica",
                                "tipoRecurso": "Documento",
                                "ubicacion": "https://recursos.hackahub.example/h2/p1/f2/v1/documento",
                                "fechaRegistro": ISODate("2026-11-27T17:00:00Z")
                            },
                            {
                                "recursoSql": NumberInt("14"),
                                "nombre": "Demostración grabada",
                                "tipoRecurso": "Video",
                                "ubicacion": "https://recursos.hackahub.example/h2/p1/f2/v1/video",
                                "fechaRegistro": ISODate("2026-11-27T17:00:00Z")
                            }
                        ]
                    }
                ]
            }
        ],
        "resultados": [
            {
                "resultadoSql": NumberInt("5"),
                "faseSql": NumberInt("3"),
                "puntajeConsolidado": NumberDecimal("82.2000"),
                "fechaConsolidacion": ISODate("2026-11-25T23:00:00Z"),
                "fechaPublicacion": ISODate("2026-11-26T00:00:00Z"),
                "estado": "Publicado"
            }
        ]
    },

    {
        "proyectoSql": NumberInt("4"),
        "retoSql": NumberInt("4"),
        "nombre": "Señal Clara",
        "descripcion": "Propuesta del equipo ficticio Punto Común.",
        "fechaRegistro": ISODate("2026-11-19T14:00:00Z"),
        "estado": "En desarrollo",
        "_id": ObjectId("afde0c865498e6e0f81e04f6"),
        "versionEsquema": NumberInt("1"),
        "hackathonId": ObjectId("c5544739bf85ef5adbffbebe"),
        "equipo": {
            "equipoSql": NumberInt("4"),
            "nombre": "Punto Común",
            "fechaCreacion": ISODate("2026-11-18T14:00:00Z"),
            "estado": "Activo",
            "integrantes": [
                {
                    "miembroSql": NumberInt("7"),
                    "participacionSql": NumberInt("11"),
                    "rolEquipo": "Coordinación",
                    "fechaIngreso": ISODate("2026-11-18T15:00:00Z")
                },
                {
                    "miembroSql": NumberInt("8"),
                    "participacionSql": NumberInt("12"),
                    "rolEquipo": "Desarrollo",
                    "fechaIngreso": ISODate("2026-11-18T15:00:00Z")
                }
            ]
        },
        "entregas": [
            {
                "faseSql": NumberInt("3"),
                "requisitoSql": NumberInt("3"),
                "versiones": [
                    {
                        "entregaSql": NumberInt("9"),
                        "numeroVersion": NumberInt("1"),
                        "fechaHoraEntrega": ISODate("2026-11-23T17:00:00Z"),
                        "estado": "Validada",
                        "recursos": [
                            {
                                "recursoSql": NumberInt("15"),
                                "nombre": "Ficha técnica",
                                "tipoRecurso": "Documento",
                                "ubicacion": "https://recursos.hackahub.example/h2/p2/f1/v1/documento",
                                "fechaRegistro": ISODate("2026-11-23T17:00:00Z")
                            },
                            {
                                "recursoSql": NumberInt("16"),
                                "nombre": "Demostración grabada",
                                "tipoRecurso": "Video",
                                "ubicacion": "https://recursos.hackahub.example/h2/p2/f1/v1/video",
                                "fechaRegistro": ISODate("2026-11-23T17:00:00Z")
                            }
                        ]
                    }
                ]
            }
        ],
        "resultados": [
            {
                "resultadoSql": NumberInt("6"),
                "faseSql": NumberInt("3"),
                "puntajeConsolidado": NumberDecimal("78.2000"),
                "fechaConsolidacion": ISODate("2026-11-25T23:00:00Z"),
                "estado": "Consolidado"
            }
        ]
    },

    {
        "proyectoSql": NumberInt("5"),
        "retoSql": NumberInt("5"),
        "nombre": "Medidor Circular",
        "descripcion": "Propuesta del equipo ficticio Circuito Vivo.",
        "fechaRegistro": ISODate("2026-11-19T14:00:00Z"),
        "estado": "Registrado",
        "_id": ObjectId("02c450c1131be081a7c9d531"),
        "versionEsquema": NumberInt("1"),
        "hackathonId": ObjectId("39732d6dea28be97c1d9cbc1"),
        "equipo": {
            "equipoSql": NumberInt("5"),
            "nombre": "Circuito Vivo",
            "fechaCreacion": ISODate("2026-11-18T14:00:00Z"),
            "estado": "Activo",
            "integrantes": [
                {
                    "miembroSql": NumberInt("9"),
                    "participacionSql": NumberInt("16"),
                    "rolEquipo": "Coordinación",
                    "fechaIngreso": ISODate("2026-11-18T15:00:00Z")
                },
                {
                    "miembroSql": NumberInt("10"),
                    "participacionSql": NumberInt("17"),
                    "rolEquipo": "Desarrollo",
                    "fechaIngreso": ISODate("2026-11-18T15:00:00Z")
                }
            ]
        },
        "entregas": [],
        "resultados": []
    }
]));
