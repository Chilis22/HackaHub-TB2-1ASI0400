# Control de versiones · HackaHub TB2

## Originales TB1 que se deben conservar

El archivo [diseno de base de datos.zip](diseno%20de%20base%20de%20datos.zip) y sus diez archivos extraídos en [01_TB1_Original](01_TB1_Original/) constituyen el respaldo de TB1. Se cotejaron las copias extraídas con el contenido del ZIP.

- SQL de creación y verificación: `HackaHub_TB1_Creacion de DB.sql` y `HackaHub_TB1_verificar.sql`.
- Modelos editables: `HackaHub_modelo_logico_v7.erd.json` y `HackaHub_modelo_fisico_SQLServer.erd.json`.
- Presentación keynote de InnovaCore en PPTX y PDF.
- Documento de desempeño de InnovaCore en DOCX y PDF.
- Informe de TB1 de InnovaCore en DOCX y PDF.

## Scripts acumulados

| Versión | Candidato | Cambio incorporado | Estado |
|---|---|---|---|
| C1 | [HackaHub_TB2_Candidato_Correccion1.sql](03_SQL_Candidato/HackaHub_TB2_Candidato_Correccion1.sql) | CHECK de autorización de excepciones en ENTREGA | Migración aplicada y verificada. Corrección aprobada por el arquitecto |
| C1–C2 | [HackaHub_TB2_Candidato_Correcciones1y2.sql](03_SQL_Candidato/HackaHub_TB2_Candidato_Correcciones1y2.sql) | UNIQUE de fase y título en REQUISITO_ENTREGA. Verificación del UNIQUE vigente de FASE | Migración aplicada y verificada. Corrección aprobada por el arquitecto |
| C1–C3 | [HackaHub_TB2_Candidato_Correcciones1a3.sql](03_SQL_Candidato/HackaHub_TB2_Candidato_Correcciones1a3.sql) | Rúbrica obligatoria en ASIGNACION_JURADO y FK compuesta por rúbrica y fase | Migración aplicada y verificada. Corrección aprobada por el arquitecto |
| C1–C4 | [HackaHub_TB2_Candidato_Correcciones1a4.sql](03_SQL_Candidato/HackaHub_TB2_Candidato_Correcciones1a4.sql) | CHECK del dominio de tipoRol | Implementación aprobada por el arquitecto. Instalación limpia verificada y paquete de cierre para revisión |

El DDL C1–C4 incorpora el CHECK de tipoRol sobre el candidato C1–C3. Para el cierre, se actualizaron únicamente las dos primeras líneas de comentario del SQL C1–C4. El contenido desde la tercera línea coincide byte a byte con el script del ZIP C4 aprobado. La instalación limpia se verificó en la base nueva `HackaHub_TB2_Prueba_Limpia`. Para la base existente se utilizaron los incrementales. [Registro de instalación limpia](05_Verificacion/CI_01_Instalacion_Limpia.txt)

## Migraciones de la base existente

1. [Migración C1](04_Migraciones/HackaHub_TB2_Migracion_Correccion1.sql)
2. [Migración C2](04_Migraciones/HackaHub_TB2_Migracion_Correccion2.sql)
3. [Migración C3](04_Migraciones/HackaHub_TB2_Migracion_Correccion3.sql)
4. [Migración C4](04_Migraciones/HackaHub_TB2_Migracion_Correccion4.sql)

El catálogo de la instancia local confirmó las cuatro correcciones activas tras C4. Los registros de la segunda ejecución de C4 confirman que reconoció la restricción existente. [Reporte técnico](05_Verificacion/Reporte_Correccion4.md)

## Modelos ERD vigentes

El paquete de cierre incluye los siguientes archivos, copiados byte a byte del ZIP de auditoría aprobado de C3. En la carpeta de trabajo, el lógico ya tenía posiciones distintas para las entidades. La comparación del JSON confirmó que ese era el único cambio local. El físico local coincidía byte a byte con el físico auditado. Durante C4 se conservaron ambos archivos locales.

| Archivo | SHA-256 de la copia auditada incluida en el ZIP de cierre |
|---|---|
| [Modelo lógico C3](06_Modelos_ERD/HackaHub_TB2_Modelo_Logico_Correccion3.erd.json) | `cf5edb3d596b1bb5c0dfc44e3c214c0fda79fc625e082acd273f3b07b07ee1d8` |
| [Modelo físico C3](06_Modelos_ERD/HackaHub_TB2_Modelo_Fisico_Correccion3.erd.json) | `e5ebdf25d31eac374ea0700505a6dd1b50d7d33f43ee6134de19d203887768e1` |

Los CHECK de C1 y C4 se conservan en SQL. El formato nativo de ERD Editor carece de representación para restricciones CHECK. [Documentación de ERD Editor](https://github.com/dineug/erd-editor-docs/blob/main/docs/guide/guides/file-import-export.md#schema-sql)

## Cierre técnico

Las cuatro correcciones están aprobadas a nivel de implementación. La instalación limpia confirmó 18 tablas, 127 columnas y 88 restricciones con las cuatro correcciones activas. Queda pendiente la revisión del paquete de cierre por el arquitecto. [Reporte de cierre](05_Verificacion/Reporte_Cierre_Tecnico_TB2.md)

## Carga relacional v2 · Etapas 2B y 2C

El arquitecto aprobó la ejecución controlada en `HackaHub_TB2_Carga_Prueba`. Se confirmaron 187 filas, 18 tablas, 88 restricciones, 29 verificaciones de integridad referencial y seis resultados recalculados. El DML versionado conserva `@HabilitarCarga = 0`. [Resumen técnico](08_Carga_Datos_SQL/Resumen_Validacion_Carga_SQL.md)
