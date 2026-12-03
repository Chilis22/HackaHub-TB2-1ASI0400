// Aplicar las reglas documentales de evaluaciones.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.runCommand({
    "collMod": "evaluaciones",
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "additionalProperties": false,
            "required": [
                "_id",
                "asignacionSql",
                "versionEsquema",
                "proyectoId",
                "hackathonId",
                "faseSql",
                "juradoParticipacionSql",
                "fechaAsignacion",
                "rubricaAplicada"
            ],
            "properties": {
                "_id": {
                    "bsonType": "objectId",
                    "description": "Identificador único de raíz en MongoDB."
                },
                "asignacionSql": {
                    "bsonType": "int",
                    "description": "ID SQL de asignacion."
                },
                "versionEsquema": {
                    "bsonType": "int",
                    "description": "Revisión de la estructura documental.",
                    "minimum": 1
                },
                "proyectoId": {
                    "bsonType": "objectId",
                    "description": "Referencia ObjectId a proyectos._id."
                },
                "hackathonId": {
                    "bsonType": "objectId",
                    "description": "Referencia ObjectId a hackathons._id. Debe coincidir con el evento del proyecto."
                },
                "faseSql": {
                    "bsonType": "int",
                    "description": "ID SQL de fase."
                },
                "juradoParticipacionSql": {
                    "bsonType": "int",
                    "description": "ID SQL de jurado participacion."
                },
                "fechaAsignacion": {
                    "bsonType": "date",
                    "description": "Fecha de asignación en asignación, como instante UTC."
                },
                "rubricaAplicada": {
                    "bsonType": "object",
                    "description": "Instantánea de criterios y ponderaciones aplicados.",
                    "additionalProperties": false,
                    "required": [
                        "rubricaSql",
                        "revision",
                        "nombre",
                        "criterios"
                    ],
                    "properties": {
                        "rubricaSql": {
                            "bsonType": "int",
                            "description": "ID SQL de rubrica."
                        },
                        "revision": {
                            "bsonType": "int",
                            "description": "Revision del bloque rubricaAplicada.",
                            "minimum": 1
                        },
                        "retoSql": {
                            "bsonType": "int",
                            "description": "ID SQL de reto."
                        },
                        "nombre": {
                            "bsonType": "string",
                            "description": "Nombre mostrado en su contexto.",
                            "maxLength": 180
                        },
                        "criterios": {
                            "bsonType": "array",
                            "description": "Criterios y rangos de la rúbrica.",
                            "items": {
                                "bsonType": "object",
                                "additionalProperties": false,
                                "required": [
                                    "criterioSql",
                                    "nombre",
                                    "orden",
                                    "ponderacion",
                                    "puntajeMinimo",
                                    "puntajeMaximo"
                                ],
                                "properties": {
                                    "criterioSql": {
                                        "bsonType": "int",
                                        "description": "ID SQL de criterio. Se resuelve en la instantánea."
                                    },
                                    "nombre": {
                                        "bsonType": "string",
                                        "description": "Nombre mostrado en su contexto.",
                                        "maxLength": 150
                                    },
                                    "descripcion": {
                                        "bsonType": "string",
                                        "description": "Descripción de negocio del elemento.",
                                        "maxLength": 1000
                                    },
                                    "orden": {
                                        "bsonType": "int",
                                        "description": "Posición del elemento dentro del padre.",
                                        "minimum": 1
                                    },
                                    "ponderacion": {
                                        "bsonType": "decimal",
                                        "description": "Peso porcentual del criterio.",
                                        "minimum": 0
                                    },
                                    "puntajeMinimo": {
                                        "bsonType": "decimal",
                                        "description": "Puntaje mínimo admisible."
                                    },
                                    "puntajeMaximo": {
                                        "bsonType": "decimal",
                                        "description": "Puntaje máximo admisible."
                                    }
                                }
                            }
                        }
                    }
                },
                "evaluacion": {
                    "bsonType": "object",
                    "description": "Evaluación opcional de la asignación.",
                    "additionalProperties": false,
                    "required": [
                        "evaluacionSql",
                        "estado",
                        "calificaciones",
                        "historial"
                    ],
                    "properties": {
                        "evaluacionSql": {
                            "bsonType": "int",
                            "description": "ID SQL de evaluacion."
                        },
                        "estado": {
                            "bsonType": "string",
                            "description": "Estado operativo del elemento.",
                            "maxLength": 30
                        },
                        "fechaInicio": {
                            "bsonType": "date",
                            "description": "Fecha de inicio en evaluacion, como instante UTC."
                        },
                        "fechaFinalizacion": {
                            "bsonType": "date",
                            "description": "Fecha de cierre en evaluacion, como instante UTC."
                        },
                        "comentarioGeneral": {
                            "bsonType": "string",
                            "description": "Comentario general del jurado.",
                            "maxLength": 1000
                        },
                        "calificaciones": {
                            "bsonType": "array",
                            "description": "Calificaciones registradas por criterio.",
                            "items": {
                                "bsonType": "object",
                                "additionalProperties": false,
                                "required": [
                                    "calificacionSql",
                                    "criterioSql",
                                    "puntaje"
                                ],
                                "properties": {
                                    "calificacionSql": {
                                        "bsonType": "int",
                                        "description": "ID SQL de calificacion."
                                    },
                                    "criterioSql": {
                                        "bsonType": "int",
                                        "description": "ID SQL de criterio. Se resuelve en la instantánea."
                                    },
                                    "puntaje": {
                                        "bsonType": "decimal",
                                        "description": "Puntaje otorgado al criterio."
                                    },
                                    "observacion": {
                                        "bsonType": "string",
                                        "description": "Observación sobre el puntaje otorgado.",
                                        "maxLength": 1000
                                    }
                                }
                            }
                        },
                        "historial": {
                            "bsonType": "array",
                            "description": "Cambios de calificación o estado.",
                            "items": {
                                "bsonType": "object",
                                "additionalProperties": false,
                                "required": [
                                    "historialSql",
                                    "responsableParticipacionSql",
                                    "tipoCambio",
                                    "campoModificado",
                                    "fechaCambio"
                                ],
                                "properties": {
                                    "historialSql": {
                                        "bsonType": "int",
                                        "description": "ID SQL de historial."
                                    },
                                    "criterioSql": {
                                        "bsonType": "int",
                                        "description": "ID SQL de criterio. Se resuelve en la instantánea."
                                    },
                                    "responsableParticipacionSql": {
                                        "bsonType": "int",
                                        "description": "ID SQL de responsable participacion."
                                    },
                                    "tipoCambio": {
                                        "bsonType": "string",
                                        "description": "Categoría del cambio de historial.",
                                        "maxLength": 50
                                    },
                                    "campoModificado": {
                                        "bsonType": "string",
                                        "description": "Campo afectado por el cambio.",
                                        "maxLength": 100
                                    },
                                    "valorAnterior": {
                                        "bsonType": "string",
                                        "description": "Valor previo preservado como texto.",
                                        "maxLength": 1000
                                    },
                                    "valorNuevo": {
                                        "bsonType": "string",
                                        "description": "Valor posterior preservado como texto.",
                                        "maxLength": 1000
                                    },
                                    "fechaCambio": {
                                        "bsonType": "date",
                                        "description": "Fecha cambio de historial, como instante UTC."
                                    },
                                    "motivoCambio": {
                                        "bsonType": "string",
                                        "description": "Justificación del cambio, cuando consta.",
                                        "maxLength": 1000
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    },
    "validationLevel": "strict",
    "validationAction": "error"
}));
