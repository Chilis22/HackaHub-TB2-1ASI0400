# HackaHub — InnovaCore

**Universidad Peruana de Ciencias Aplicadas**  
**1ASI0400 — Diseño de Base de Datos · NRC 8884**

HackaHub organiza hackatones con equipos, retos, entregas versionadas y evaluaciones de jurados. La solución académica conserva la trazabilidad de las entregas, las rúbricas aplicadas y los resultados. SQL Server y MongoDB son dos implementaciones independientes de escenarios equivalentes.

## Integrantes

- Chilingano Salas Diego Yahir
- Cusi Quispe Mathias Ivano
- Huarancca Evangelista Duval Paul
- Arroyo Quispe Jesus Dario
- Leonardo Cueva Hugo Jeremy

## Tecnologías y resultados

| Implementación | Herramientas | Resultados |
| --- | --- | --- |
| SQL Server | SQL Server 2025, SSMS, sqlcmd y ERD Editor | 18 tablas, 187 registros ficticios, 88 restricciones, 15 consultas, 4 procedimientos, 1 función y 1 trigger. |
| MongoDB | MongoDB 8.0.34, mongosh, Compass y Hackolade | 3 colecciones, 22 documentos raíz, 3 validadores, 12 índices y 10 consultas. |

## Diagramas

### Relacional

![Diagrama relacional físico](01_SQL_Server/01_Modelos/Modelo_Fisico.png)

[Diagrama lógico](01_SQL_Server/01_Modelos/Modelo_Logico.png) · [Modelo lógico editable](01_SQL_Server/01_Modelos/Modelo_Logico.erd.json) · [Modelo físico editable](01_SQL_Server/01_Modelos/Modelo_Fisico.erd.json)

### Documental

![Diagrama documental](02_MongoDB/01_Modelo_Documental/HackaHub_TB2_Diagrama_Documental_Final.png)

## Organización y reproducción

- [01_SQL_Server](01_SQL_Server/) reúne modelos, creación, carga, consultas, objetos SQL y verificaciones.
- [02_MongoDB](02_MongoDB/) reúne el modelo documental, la implementación, consultas y verificaciones. Los TXT son la modalidad principal en Compass y los JS ofrecen ejecución mediante archivo.
- [03_Documentacion](03_Documentacion/) reúne guías, diccionario y catálogo.

Sigue la [guía de SQL Server](03_Documentacion/Guia_Ejecucion_SQL_Server.md) o la [guía de MongoDB](03_Documentacion/Guia_Ejecucion_MongoDB.md) en un entorno nuevo y vacío para creación y carga. Consulta el [diccionario de datos](03_Documentacion/Diccionario_Datos.md) y el [catálogo de 25 consultas](03_Documentacion/Catalogo_Consultas.md).
