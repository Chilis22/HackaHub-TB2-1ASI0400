// Aplicar las reglas documentales de proyectos.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.runCommand({
    "collMod": "proyectos",
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "additionalProperties": false,
            "required": [
                "_id",
                "proyectoSql",
                "versionEsquema",
                "hackathonId",
                "retoSql",
                "nombre",
                "descripcion",
                "fechaRegistro",
                "estado",
                "equipo",
                "entregas",
                "resultados"
            ],
            "properties": {
                "_id": {
                    "bsonType": "objectId",
                    "description": "Identificador único de raíz en MongoDB."
                },
                "proyectoSql": {
                    "bsonType": "int",
                    "description": "ID SQL de proyecto."
                },
                "versionEsquema": {
                    "bsonType": "int",
                    "description": "Revisión de la estructura documental.",
                    "minimum": 1
                },
                "hackathonId": {
                    "bsonType": "objectId",
                    "description": "Referencia ObjectId a hackathons._id."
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
                "descripcion": {
                    "bsonType": "string",
                    "description": "Descripción de negocio del elemento.",
                    "maxLength": 1000
                },
                "fechaRegistro": {
                    "bsonType": "date",
                    "description": "Fecha de registro en proyecto, como instante UTC."
                },
                "estado": {
                    "bsonType": "string",
                    "description": "Estado operativo del elemento.",
                    "maxLength": 30
                },
                "equipo": {
                    "bsonType": "object",
                    "description": "Equipo del bloque proyecto.",
                    "additionalProperties": false,
                    "required": [
                        "equipoSql",
                        "nombre",
                        "fechaCreacion",
                        "estado",
                        "integrantes"
                    ],
                    "properties": {
                        "equipoSql": {
                            "bsonType": "int",
                            "description": "ID SQL de equipo."
                        },
                        "nombre": {
                            "bsonType": "string",
                            "description": "Nombre mostrado en su contexto.",
                            "maxLength": 150
                        },
                        "fechaCreacion": {
                            "bsonType": "date",
                            "description": "Fecha de creación en equipo, como instante UTC."
                        },
                        "estado": {
                            "bsonType": "string",
                            "description": "Estado operativo del elemento.",
                            "maxLength": 30
                        },
                        "integrantes": {
                            "bsonType": "array",
                            "description": "Lista de integrantes.",
                            "items": {
                                "bsonType": "object",
                                "additionalProperties": false,
                                "required": [
                                    "miembroSql",
                                    "participacionSql",
                                    "fechaIngreso"
                                ],
                                "properties": {
                                    "miembroSql": {
                                        "bsonType": "int",
                                        "description": "ID SQL de miembro."
                                    },
                                    "participacionSql": {
                                        "bsonType": "int",
                                        "description": "ID SQL de participacion."
                                    },
                                    "rolEquipo": {
                                        "bsonType": "string",
                                        "description": "Función del miembro dentro del equipo.",
                                        "maxLength": 50
                                    },
                                    "fechaIngreso": {
                                        "bsonType": "date",
                                        "description": "Fecha ingreso de integrantes, como instante UTC."
                                    },
                                    "fechaSalida": {
                                        "bsonType": "date",
                                        "description": "Fecha salida de integrantes, como instante UTC."
                                    }
                                }
                            }
                        }
                    }
                },
                "entregas": {
                    "bsonType": "array",
                    "description": "Grupos de entregas por requisito.",
                    "items": {
                        "bsonType": "object",
                        "additionalProperties": false,
                        "required": [
                            "faseSql",
                            "requisitoSql",
                            "versiones"
                        ],
                        "properties": {
                            "faseSql": {
                                "bsonType": "int",
                                "description": "ID SQL de fase."
                            },
                            "requisitoSql": {
                                "bsonType": "int",
                                "description": "ID SQL de requisito."
                            },
                            "versiones": {
                                "bsonType": "array",
                                "description": "Historial de versiones del grupo.",
                                "items": {
                                    "bsonType": "object",
                                    "additionalProperties": false,
                                    "required": [
                                        "entregaSql",
                                        "numeroVersion",
                                        "fechaHoraEntrega",
                                        "estado",
                                        "recursos"
                                    ],
                                    "properties": {
                                        "entregaSql": {
                                            "bsonType": "int",
                                            "description": "ID SQL de entrega."
                                        },
                                        "numeroVersion": {
                                            "bsonType": "int",
                                            "description": "Número consecutivo de la versión.",
                                            "minimum": 1
                                        },
                                        "fechaHoraEntrega": {
                                            "bsonType": "date",
                                            "description": "Instante de recepción en versiones, como instante UTC."
                                        },
                                        "estado": {
                                            "bsonType": "string",
                                            "description": "Estado operativo del elemento.",
                                            "maxLength": 30
                                        },
                                        "excepcion": {
                                            "bsonType": "object",
                                            "description": "Motivo y autorización de la versión.",
                                            "additionalProperties": false,
                                            "required": [
                                                "motivo",
                                                "autorizadoPorParticipacionSql",
                                                "fechaAutorizacion"
                                            ],
                                            "properties": {
                                                "motivo": {
                                                    "bsonType": "string",
                                                    "description": "Justificación de la excepción.",
                                                    "maxLength": 1000
                                                },
                                                "autorizadoPorParticipacionSql": {
                                                    "bsonType": "int",
                                                    "description": "ID SQL de autorizado por participacion."
                                                },
                                                "fechaAutorizacion": {
                                                    "bsonType": "date",
                                                    "description": "Fecha autorizacion de excepcion, como instante UTC."
                                                }
                                            }
                                        },
                                        "recursos": {
                                            "bsonType": "array",
                                            "description": "Lista de recursos.",
                                            "items": {
                                                "bsonType": "object",
                                                "additionalProperties": false,
                                                "required": [
                                                    "recursoSql",
                                                    "nombre",
                                                    "tipoRecurso",
                                                    "ubicacion",
                                                    "fechaRegistro"
                                                ],
                                                "properties": {
                                                    "recursoSql": {
                                                        "bsonType": "int",
                                                        "description": "ID SQL de recurso."
                                                    },
                                                    "nombre": {
                                                        "bsonType": "string",
                                                        "description": "Nombre mostrado en su contexto.",
                                                        "maxLength": 180
                                                    },
                                                    "tipoRecurso": {
                                                        "bsonType": "string",
                                                        "description": "Categoría del recurso de entrega.",
                                                        "maxLength": 50
                                                    },
                                                    "ubicacion": {
                                                        "bsonType": "string",
                                                        "description": "Enlace al recurso sin binarios.",
                                                        "maxLength": 2048
                                                    },
                                                    "descripcion": {
                                                        "bsonType": "string",
                                                        "description": "Descripción de negocio del elemento.",
                                                        "maxLength": 1000
                                                    },
                                                    "fechaRegistro": {
                                                        "bsonType": "date",
                                                        "description": "Fecha de registro en recursos, como instante UTC."
                                                    }
                                                }
                                            }
                                        }
                                    }
                                },
                                "minItems": 1
                            }
                        }
                    }
                },
                "resultados": {
                    "bsonType": "array",
                    "description": "Lista de resultados.",
                    "items": {
                        "bsonType": "object",
                        "additionalProperties": false,
                        "required": [
                            "resultadoSql",
                            "faseSql",
                            "puntajeConsolidado",
                            "fechaConsolidacion",
                            "estado"
                        ],
                        "properties": {
                            "resultadoSql": {
                                "bsonType": "int",
                                "description": "ID SQL de resultado."
                            },
                            "faseSql": {
                                "bsonType": "int",
                                "description": "ID SQL de fase."
                            },
                            "puntajeConsolidado": {
                                "bsonType": "decimal",
                                "description": "Valor registrado para el proyecto y la fase."
                            },
                            "fechaConsolidacion": {
                                "bsonType": "date",
                                "description": "Fecha de consolidación en resultados, como instante UTC."
                            },
                            "fechaPublicacion": {
                                "bsonType": "date",
                                "description": "Fecha de publicación en resultados, como instante UTC."
                            },
                            "estado": {
                                "bsonType": "string",
                                "description": "Estado operativo del elemento.",
                                "maxLength": 30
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
