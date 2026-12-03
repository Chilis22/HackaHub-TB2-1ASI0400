// Insertar el lote aprobado de evaluaciones.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.evaluaciones.insertMany([
    {
        "asignacionSql": NumberInt("1"),
        "faseSql": NumberInt("1"),
        "juradoParticipacionSql": NumberInt("5"),
        "fechaAsignacion": ISODate("2026-04-25T19:00:00Z"),
        "_id": ObjectId("eaf5b67cf36117077c0507e2"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("a882afe519865632fd2ef401"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("1"),
            "nombre": "Calidad de prototipo",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("1"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-04-25T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-04-25T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("1"),
                    "criterioSql": NumberInt("1"),
                    "puntaje": NumberDecimal("81.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("2"),
                    "criterioSql": NumberInt("2"),
                    "puntaje": NumberDecimal("76.00")
                }
            ],
            "historial": [
                {
                    "historialSql": NumberInt("1"),
                    "criterioSql": NumberInt("1"),
                    "responsableParticipacionSql": NumberInt("5"),
                    "tipoCambio": "Ajuste",
                    "campoModificado": "puntaje",
                    "valorAnterior": "79",
                    "valorNuevo": "81",
                    "fechaCambio": ISODate("2026-04-25T21:00:00Z"),
                    "motivoCambio": "Evidencia técnica verificada."
                },
                {
                    "historialSql": NumberInt("2"),
                    "responsableParticipacionSql": NumberInt("5"),
                    "tipoCambio": "Cierre",
                    "campoModificado": "estado",
                    "valorAnterior": "En curso",
                    "valorNuevo": "Finalizada",
                    "fechaCambio": ISODate("2026-04-25T22:00:00Z")
                }
            ]
        }
    },

    {
        "asignacionSql": NumberInt("2"),
        "faseSql": NumberInt("1"),
        "juradoParticipacionSql": NumberInt("6"),
        "fechaAsignacion": ISODate("2026-04-25T19:00:00Z"),
        "_id": ObjectId("27d692e619cab9d44393fafb"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("a882afe519865632fd2ef401"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("1"),
            "nombre": "Calidad de prototipo",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("2"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-04-25T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-04-25T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("3"),
                    "criterioSql": NumberInt("1"),
                    "puntaje": NumberDecimal("83.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("4"),
                    "criterioSql": NumberInt("2"),
                    "puntaje": NumberDecimal("79.00")
                }
            ],
            "historial": []
        }
    },

    {
        "asignacionSql": NumberInt("3"),
        "faseSql": NumberInt("2"),
        "juradoParticipacionSql": NumberInt("5"),
        "fechaAsignacion": ISODate("2026-04-29T19:00:00Z"),
        "_id": ObjectId("9f12227590a2b4fb7a5229dc"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("a882afe519865632fd2ef401"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("2"),
            "nombre": "Calidad de demostración",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("3"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-04-29T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-04-29T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("5"),
                    "criterioSql": NumberInt("3"),
                    "puntaje": NumberDecimal("84.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("6"),
                    "criterioSql": NumberInt("4"),
                    "puntaje": NumberDecimal("79.00")
                }
            ],
            "historial": [
                {
                    "historialSql": NumberInt("3"),
                    "criterioSql": NumberInt("3"),
                    "responsableParticipacionSql": NumberInt("5"),
                    "tipoCambio": "Ajuste",
                    "campoModificado": "puntaje",
                    "valorAnterior": "82",
                    "valorNuevo": "84",
                    "fechaCambio": ISODate("2026-04-29T21:00:00Z"),
                    "motivoCambio": "Evidencia técnica verificada."
                },
                {
                    "historialSql": NumberInt("4"),
                    "responsableParticipacionSql": NumberInt("5"),
                    "tipoCambio": "Cierre",
                    "campoModificado": "estado",
                    "valorAnterior": "En curso",
                    "valorNuevo": "Finalizada",
                    "fechaCambio": ISODate("2026-04-29T22:00:00Z")
                }
            ]
        }
    },

    {
        "asignacionSql": NumberInt("4"),
        "faseSql": NumberInt("2"),
        "juradoParticipacionSql": NumberInt("6"),
        "fechaAsignacion": ISODate("2026-04-29T19:00:00Z"),
        "_id": ObjectId("982c6d6f8fcc7b6410feaac5"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("a882afe519865632fd2ef401"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("2"),
            "nombre": "Calidad de demostración",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("4"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-04-29T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-04-29T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("7"),
                    "criterioSql": NumberInt("3"),
                    "puntaje": NumberDecimal("86.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("8"),
                    "criterioSql": NumberInt("4"),
                    "puntaje": NumberDecimal("82.00")
                }
            ],
            "historial": []
        }
    },

    {
        "asignacionSql": NumberInt("5"),
        "faseSql": NumberInt("1"),
        "juradoParticipacionSql": NumberInt("5"),
        "fechaAsignacion": ISODate("2026-04-25T19:00:00Z"),
        "_id": ObjectId("86d432078f24119d2f66393c"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("1351cffbf64f87d53de763bb"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("1"),
            "nombre": "Calidad de prototipo",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("5"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-04-25T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-04-25T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("9"),
                    "criterioSql": NumberInt("1"),
                    "puntaje": NumberDecimal("77.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("10"),
                    "criterioSql": NumberInt("2"),
                    "puntaje": NumberDecimal("72.00")
                }
            ],
            "historial": []
        }
    },

    {
        "asignacionSql": NumberInt("6"),
        "faseSql": NumberInt("1"),
        "juradoParticipacionSql": NumberInt("6"),
        "fechaAsignacion": ISODate("2026-04-25T19:00:00Z"),
        "_id": ObjectId("7300e9f8c3bdbfc91193dbc0"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("1351cffbf64f87d53de763bb"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("1"),
            "nombre": "Calidad de prototipo",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("6"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-04-25T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-04-25T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("11"),
                    "criterioSql": NumberInt("1"),
                    "puntaje": NumberDecimal("79.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("12"),
                    "criterioSql": NumberInt("2"),
                    "puntaje": NumberDecimal("75.00")
                }
            ],
            "historial": []
        }
    },

    {
        "asignacionSql": NumberInt("7"),
        "faseSql": NumberInt("2"),
        "juradoParticipacionSql": NumberInt("5"),
        "fechaAsignacion": ISODate("2026-04-30T19:00:00Z"),
        "_id": ObjectId("a256528100360e4b92719731"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("1351cffbf64f87d53de763bb"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("2"),
            "nombre": "Calidad de demostración",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("7"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-04-30T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-04-30T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("13"),
                    "criterioSql": NumberInt("3"),
                    "puntaje": NumberDecimal("80.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("14"),
                    "criterioSql": NumberInt("4"),
                    "puntaje": NumberDecimal("75.00")
                }
            ],
            "historial": []
        }
    },

    {
        "asignacionSql": NumberInt("8"),
        "faseSql": NumberInt("2"),
        "juradoParticipacionSql": NumberInt("6"),
        "fechaAsignacion": ISODate("2026-04-30T19:00:00Z"),
        "_id": ObjectId("02283fc0e632a331bf18037b"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("1351cffbf64f87d53de763bb"),
        "hackathonId": ObjectId("78cb5ef2341c0e0406cb2506"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("2"),
            "nombre": "Calidad de demostración",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("8"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-04-30T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-04-30T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("15"),
                    "criterioSql": NumberInt("3"),
                    "puntaje": NumberDecimal("82.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("16"),
                    "criterioSql": NumberInt("4"),
                    "puntaje": NumberDecimal("78.00")
                }
            ],
            "historial": []
        }
    },

    {
        "asignacionSql": NumberInt("9"),
        "faseSql": NumberInt("3"),
        "juradoParticipacionSql": NumberInt("13"),
        "fechaAsignacion": ISODate("2026-11-25T19:00:00Z"),
        "_id": ObjectId("2024d91d4a5f27994c37079f"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("a07c182df16d0d6afe1d6e7c"),
        "hackathonId": ObjectId("c5544739bf85ef5adbffbebe"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("3"),
            "nombre": "Calidad de prototipo",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("9"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-11-25T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-11-25T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("17"),
                    "criterioSql": NumberInt("5"),
                    "puntaje": NumberDecimal("83.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("18"),
                    "criterioSql": NumberInt("6"),
                    "puntaje": NumberDecimal("78.00")
                }
            ],
            "historial": [
                {
                    "historialSql": NumberInt("5"),
                    "criterioSql": NumberInt("5"),
                    "responsableParticipacionSql": NumberInt("13"),
                    "tipoCambio": "Ajuste",
                    "campoModificado": "puntaje",
                    "valorAnterior": "81",
                    "valorNuevo": "83",
                    "fechaCambio": ISODate("2026-11-25T21:00:00Z"),
                    "motivoCambio": "Evidencia técnica verificada."
                },
                {
                    "historialSql": NumberInt("6"),
                    "responsableParticipacionSql": NumberInt("13"),
                    "tipoCambio": "Cierre",
                    "campoModificado": "estado",
                    "valorAnterior": "En curso",
                    "valorNuevo": "Finalizada",
                    "fechaCambio": ISODate("2026-11-25T22:00:00Z")
                }
            ]
        }
    },

    {
        "asignacionSql": NumberInt("10"),
        "faseSql": NumberInt("3"),
        "juradoParticipacionSql": NumberInt("14"),
        "fechaAsignacion": ISODate("2026-11-25T19:00:00Z"),
        "_id": ObjectId("381b463576118de6d2c7a04f"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("a07c182df16d0d6afe1d6e7c"),
        "hackathonId": ObjectId("c5544739bf85ef5adbffbebe"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("3"),
            "nombre": "Calidad de prototipo",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("10"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-11-25T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-11-25T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("19"),
                    "criterioSql": NumberInt("5"),
                    "puntaje": NumberDecimal("85.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("20"),
                    "criterioSql": NumberInt("6"),
                    "puntaje": NumberDecimal("81.00")
                }
            ],
            "historial": []
        }
    },

    {
        "asignacionSql": NumberInt("11"),
        "faseSql": NumberInt("4"),
        "juradoParticipacionSql": NumberInt("13"),
        "fechaAsignacion": ISODate("2026-11-27T19:00:00Z"),
        "_id": ObjectId("4b7f2f809fa15741fbb97f21"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("a07c182df16d0d6afe1d6e7c"),
        "hackathonId": ObjectId("c5544739bf85ef5adbffbebe"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("4"),
            "retoSql": NumberInt("3"),
            "nombre": "Calidad de demostración",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("11"),
            "estado": "En curso",
            "fechaInicio": ISODate("2026-11-27T20:00:00Z"),
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("21"),
                    "criterioSql": NumberInt("7"),
                    "puntaje": NumberDecimal("86.00"),
                    "observacion": "Demostración técnica revisada."
                }
            ],
            "historial": [
                {
                    "historialSql": NumberInt("7"),
                    "criterioSql": NumberInt("7"),
                    "responsableParticipacionSql": NumberInt("13"),
                    "tipoCambio": "Ajuste",
                    "campoModificado": "puntaje",
                    "valorAnterior": "84",
                    "valorNuevo": "86",
                    "fechaCambio": ISODate("2026-11-27T21:00:00Z"),
                    "motivoCambio": "Evidencia técnica verificada."
                }
            ]
        }
    },

    {
        "asignacionSql": NumberInt("12"),
        "faseSql": NumberInt("4"),
        "juradoParticipacionSql": NumberInt("14"),
        "fechaAsignacion": ISODate("2026-11-27T19:00:00Z"),
        "_id": ObjectId("aae451e8b494fa0e503fc542"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("a07c182df16d0d6afe1d6e7c"),
        "hackathonId": ObjectId("c5544739bf85ef5adbffbebe"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("4"),
            "retoSql": NumberInt("3"),
            "nombre": "Calidad de demostración",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("12"),
            "estado": "Pendiente",
            "calificaciones": [],
            "historial": []
        }
    },

    {
        "asignacionSql": NumberInt("13"),
        "faseSql": NumberInt("3"),
        "juradoParticipacionSql": NumberInt("13"),
        "fechaAsignacion": ISODate("2026-11-25T19:00:00Z"),
        "_id": ObjectId("5228c5e13fda828585c87c46"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("afde0c865498e6e0f81e04f6"),
        "hackathonId": ObjectId("c5544739bf85ef5adbffbebe"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("3"),
            "nombre": "Calidad de prototipo",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("13"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-11-25T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-11-25T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("22"),
                    "criterioSql": NumberInt("5"),
                    "puntaje": NumberDecimal("79.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("23"),
                    "criterioSql": NumberInt("6"),
                    "puntaje": NumberDecimal("74.00")
                }
            ],
            "historial": []
        }
    },

    {
        "asignacionSql": NumberInt("14"),
        "faseSql": NumberInt("3"),
        "juradoParticipacionSql": NumberInt("14"),
        "fechaAsignacion": ISODate("2026-11-25T19:00:00Z"),
        "_id": ObjectId("e8bc66b248daea4fcc634432"),
        "versionEsquema": NumberInt("1"),
        "proyectoId": ObjectId("afde0c865498e6e0f81e04f6"),
        "hackathonId": ObjectId("c5544739bf85ef5adbffbebe"),
        "rubricaAplicada": {
            "rubricaSql": NumberInt("3"),
            "nombre": "Calidad de prototipo",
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
        },
        "evaluacion": {
            "evaluacionSql": NumberInt("14"),
            "estado": "Finalizada",
            "fechaInicio": ISODate("2026-11-25T20:00:00Z"),
            "fechaFinalizacion": ISODate("2026-11-25T22:00:00Z"),
            "comentarioGeneral": "Revisión de la evidencia recibida.",
            "calificaciones": [
                {
                    "calificacionSql": NumberInt("24"),
                    "criterioSql": NumberInt("5"),
                    "puntaje": NumberDecimal("81.00"),
                    "observacion": "Demostración técnica revisada."
                },
                {
                    "calificacionSql": NumberInt("25"),
                    "criterioSql": NumberInt("6"),
                    "puntaje": NumberDecimal("77.00")
                }
            ],
            "historial": []
        }
    }
]));
