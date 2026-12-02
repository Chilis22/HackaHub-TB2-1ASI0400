# HackaHub TB2 · InnovaCore

Proyecto académico del curso **1ASI0400 — Diseño de Base de Datos**, UPC. HackaHub modela hackatones, entregas y evaluaciones con jurados.

| Ubicación | Contenido |
| --- | --- |
| `03_SQL_Candidato/`, `04_Migraciones/`, `05_Verificacion/` | DDL SQL Server acumulado, correcciones e inventario |
| `06_Modelos_ERD/` | Modelos relacionales editables y vistas |
| `07_Modelo_Documental/` | Arquitectura aprobada, mapa relacional-documental, plan de consultas y guía de modelado |
| `08_Carga_Datos_SQL/` | Lote relacional validado y verificador |
| `12_Cierre_Modelo_Documental/` | Modelo Hackolade editable y diagrama final |
| `13_Implementacion_MongoDB/` | Scripts de prueba, validadores, índices, lote BSON y pruebas 4B |
| `15_Implementacion_MongoDB_Final/` | Scripts e insumos 4C, observador y guía de reproducción |
| `20_Consultas_SQL_Academicas/` | Consultas académicas de SQL Server, objetos y pruebas |
| `docker/` | Compose, plantilla de variables vacía e instrucciones locales |

## Estado técnico

SQL Server fue validado con 187 registros ficticios en 18 tablas. MongoDB 8.0.34 se validó con 22 documentos en tres colecciones, tres validadores estrictos y 12 índices. En 4B se completaron 16 pruebas. En 4C la base definitiva coincidió con la de prueba por contenido BSON y configuración. Las diez consultas académicas de MongoDB siguen pendientes.

## Consultas académicas de SQL Server

La versión académica reúne **15 consultas** en cinco módulos, cuatro procedimientos almacenados, una función escalar y un trigger de control. Usa la base **HackaHub_TB2_Consultas_Academicas** y el corte del **27 de noviembre de 2026**.

Se verificaron las 15 consultas, los seis casos del trigger y los seis resultados consolidados. La copia académica conservó 187 registros y 88 restricciones. El trigger controla los cambios efectivos de puntaje mediante UPDATE y no registra automáticamente el historial.

[Carpeta de consultas](20_Consultas_SQL_Academicas/) · [Guía de ejecución](20_Consultas_SQL_Academicas/08_Documentacion/Guia_Ejecucion.md) · [Catálogo de consultas](20_Consultas_SQL_Academicas/08_Documentacion/Catalogo_Consultas.md)

## Reproducción

1. Para SQL Server, revisar el [resumen de validación](08_Carga_Datos_SQL/Resumen_Validacion_Carga_SQL.md) y seguir el [plan de carga](08_Carga_Datos_SQL/Plan_Carga_Datos_TB2.md) en una base de prueba autorizada.
2. Para MongoDB, preparar Docker siguiendo [la guía del entorno](docker/README_DOCKER.md). Las credenciales se configuran en un archivo local ignorado.
3. Preparar `hackahub_tb2_prueba` con la [guía 4B](13_Implementacion_MongoDB/documentacion/Guia_Ejecucion_4B.md). Las pruebas de validación se ejecutan en esa base.
4. Para 4C, usar las copias ya incluidas en el repositorio. Omitir el paso de regeneración histórica con `preparar_copias.py` de la [guía 4C](15_Implementacion_MongoDB_Final/Guia_Reproduccion_MongoDB.md). Crear el directorio local `15_Implementacion_MongoDB_Final/evidencias` y verificar las copias del contenedor contra `Get-FileHash` de los archivos locales. Ejecutar la secuencia bajo autorización explícita y solo con la base definitiva ausente. La verificación necesita la base de prueba en la misma instancia. El lote MongoDB se materializa sin conexión a SQL Server.

Las herramientas históricas de preparación y auditoría estática, incluidas `verificaciones/estatica.cjs` y `preparar_fuente.py`, quedan fuera de la distribución del repositorio. La reproducción utiliza los scripts y lotes BSON ya preparados y verificados.

## Versionado

Usar mensajes breves con el formato `tipo(alcance): descripción`. Revisar el diff en staging antes de confirmar y excluir credenciales, archivos locales y auditorías intermedias.

