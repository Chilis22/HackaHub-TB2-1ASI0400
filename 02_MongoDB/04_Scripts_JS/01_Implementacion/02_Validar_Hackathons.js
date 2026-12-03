// Aplicar las reglas documentales de hackathons.
db = db.getSiblingDB("hackahub_tb2_academica");

printjson(db.runCommand({
    "collMod": "hackathons",
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "additionalProperties": false,
            "required": [
                "_id",
                "hackathonSql",
                "versionEsquema",
                "nombre",
                "descripcion",
                "estado",
                "fechaInicio",
                "fechaFin",
                "fechaRegistro",
                "inscripcion",
                "configEquipo",
                "retos",
                "fases",
                "participaciones"
            ],
            "properties": {
                "_id": {
                    "bsonType": "objectId",
                    "description": "Identificador único de raíz en MongoDB."
                },
                "hackathonSql": {
                    "bsonType": "int",
                    "description": "ID SQL de hackathon."
                },
                "versionEsquema": {
                    "bsonType": "int",
                    "description": "Revisión de la estructura documental.",
                    "minimum": 1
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
                "estado": {
                    "bsonType": "string",
                    "description": "Estado operativo del elemento.",
                    "maxLength": 30
                },
                "fechaInicio": {
                    "bsonType": "string",
                    "description": "Día civil ISO de inicio.",
                    "minLength": 10,
                    "maxLength": 10,
                    "pattern": "^\\d{4}-\\d{2}-\\d{2}$"
                },
                "fechaFin": {
                    "bsonType": "string",
                    "description": "Día civil ISO de fin.",
                    "minLength": 10,
                    "maxLength": 10,
                    "pattern": "^\\d{4}-\\d{2}-\\d{2}$"
                },
                "fechaRegistro": {
                    "bsonType": "date",
                    "description": "Fecha de registro en evento, como instante UTC."
                },
                "inscripcion": {
                    "bsonType": "object",
                    "description": "Ventana de inscripción en días civiles.",
                    "additionalProperties": false,
                    "required": [
                        "inicio",
                        "fin"
                    ],
                    "properties": {
                        "inicio": {
                            "bsonType": "string",
                            "description": "Primer día civil de inscripción.",
                            "minLength": 10,
                            "maxLength": 10,
                            "pattern": "^\\d{4}-\\d{2}-\\d{2}$"
                        },
                        "fin": {
                            "bsonType": "string",
                            "description": "Último día civil de inscripción.",
                            "minLength": 10,
                            "maxLength": 10,
                            "pattern": "^\\d{4}-\\d{2}-\\d{2}$"
                        }
                    }
                },
                "configEquipo": {
                    "bsonType": "object",
                    "description": "Reglas de tamaño del equipo.",
                    "additionalProperties": false,
                    "required": [
                        "minimo",
                        "maximo"
                    ],
                    "properties": {
                        "minimo": {
                            "bsonType": "int",
                            "description": "Mínimo de integrantes activos.",
                            "minimum": 1
                        },
                        "maximo": {
                            "bsonType": "int",
                            "description": "Máximo de integrantes activos.",
                            "minimum": 1
                        }
                    }
                },
                "retos": {
                    "bsonType": "array",
                    "description": "Lista de retos.",
                    "items": {
                        "bsonType": "object",
                        "additionalProperties": false,
                        "required": [
                            "retoSql",
                            "nombre",
                            "descripcion",
                            "estado"
                        ],
                        "properties": {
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
                            "estado": {
                                "bsonType": "string",
                                "description": "Estado operativo del elemento.",
                                "maxLength": 30
                            }
                        }
                    }
                },
                "fases": {
                    "bsonType": "array",
                    "description": "Lista de fases.",
                    "items": {
                        "bsonType": "object",
                        "additionalProperties": false,
                        "required": [
                            "faseSql",
                            "nombre",
                            "orden",
                            "fechaInicio",
                            "fechaFin",
                            "estado",
                            "requisitos",
                            "rubricas"
                        ],
                        "properties": {
                            "faseSql": {
                                "bsonType": "int",
                                "description": "ID SQL de fase."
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
                            "fechaInicio": {
                                "bsonType": "date",
                                "description": "Fecha de inicio en fases, como instante UTC."
                            },
                            "fechaFin": {
                                "bsonType": "date",
                                "description": "Fecha de fin en fases, como instante UTC."
                            },
                            "estado": {
                                "bsonType": "string",
                                "description": "Estado operativo del elemento.",
                                "maxLength": 30
                            },
                            "requisitos": {
                                "bsonType": "array",
                                "description": "Lista de requisitos.",
                                "items": {
                                    "bsonType": "object",
                                    "additionalProperties": false,
                                    "required": [
                                        "requisitoSql",
                                        "titulo",
                                        "descripcion",
                                        "fechaLimite",
                                        "obligatorio",
                                        "permiteActualizacion",
                                        "estado"
                                    ],
                                    "properties": {
                                        "requisitoSql": {
                                            "bsonType": "int",
                                            "description": "ID SQL de requisito."
                                        },
                                        "titulo": {
                                            "bsonType": "string",
                                            "description": "Título del requisito de la fase.",
                                            "maxLength": 180
                                        },
                                        "descripcion": {
                                            "bsonType": "string",
                                            "description": "Descripción de negocio del elemento.",
                                            "maxLength": 1000
                                        },
                                        "fechaLimite": {
                                            "bsonType": "date",
                                            "description": "Fecha límite en requisitos, como instante UTC."
                                        },
                                        "obligatorio": {
                                            "bsonType": "bool",
                                            "description": "Indica si se exige el requisito."
                                        },
                                        "permiteActualizacion": {
                                            "bsonType": "bool",
                                            "description": "Indica si se admiten nuevas versiones."
                                        },
                                        "estado": {
                                            "bsonType": "string",
                                            "description": "Estado operativo del elemento.",
                                            "maxLength": 30
                                        }
                                    }
                                }
                            },
                            "rubricas": {
                                "bsonType": "array",
                                "description": "Lista de rubricas.",
                                "items": {
                                    "bsonType": "object",
                                    "additionalProperties": false,
                                    "required": [
                                        "rubricaSql",
                                        "revision",
                                        "nombre",
                                        "fechaCreacion",
                                        "estado",
                                        "criterios"
                                    ],
                                    "properties": {
                                        "rubricaSql": {
                                            "bsonType": "int",
                                            "description": "ID SQL de rubrica."
                                        },
                                        "revision": {
                                            "bsonType": "int",
                                            "description": "Revision del bloque rubricas.",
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
                                        "descripcion": {
                                            "bsonType": "string",
                                            "description": "Descripción de negocio del elemento.",
                                            "maxLength": 1000
                                        },
                                        "fechaCreacion": {
                                            "bsonType": "date",
                                            "description": "Fecha de creación en rubricas, como instante UTC."
                                        },
                                        "estado": {
                                            "bsonType": "string",
                                            "description": "Estado operativo del elemento.",
                                            "maxLength": 30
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
                                                    "ponderacion",
                                                    "puntajeMinimo",
                                                    "puntajeMaximo",
                                                    "orden"
                                                ],
                                                "properties": {
                                                    "criterioSql": {
                                                        "bsonType": "int",
                                                        "description": "ID SQL de criterio."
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
                                                    },
                                                    "orden": {
                                                        "bsonType": "int",
                                                        "description": "Posición del elemento dentro del padre.",
                                                        "minimum": 1
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                },
                "participaciones": {
                    "bsonType": "array",
                    "description": "Lista de participaciones.",
                    "items": {
                        "bsonType": "object",
                        "additionalProperties": false,
                        "required": [
                            "participacionSql",
                            "personaSql",
                            "nombres",
                            "apellidos",
                            "tipoRol",
                            "estado",
                            "fechaRegistro"
                        ],
                        "properties": {
                            "participacionSql": {
                                "bsonType": "int",
                                "description": "ID SQL de participacion."
                            },
                            "personaSql": {
                                "bsonType": "int",
                                "description": "ID SQL de persona."
                            },
                            "nombres": {
                                "bsonType": "string",
                                "description": "Nombres del bloque participaciones.",
                                "maxLength": 120
                            },
                            "apellidos": {
                                "bsonType": "string",
                                "description": "Apellidos del bloque participaciones.",
                                "maxLength": 120
                            },
                            "tipoRol": {
                                "bsonType": "string",
                                "description": "Participante, Jurado u Organizador.",
                                "maxLength": 30,
                                "enum": [
                                    "Participante",
                                    "Jurado",
                                    "Organizador"
                                ]
                            },
                            "estado": {
                                "bsonType": "string",
                                "description": "Estado operativo del elemento.",
                                "maxLength": 30
                            },
                            "fechaRegistro": {
                                "bsonType": "date",
                                "description": "Fecha de registro en participaciones, como instante UTC."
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
