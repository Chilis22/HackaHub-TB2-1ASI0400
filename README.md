# HackaHub TB2 · InnovaCore

HackaHub es un proyecto académico para gestionar hackatones, fases, entregas y evaluaciones con jurados. Corresponde al curso **1ASI0400 — Diseño de Base de Datos** de la UPC.

El diseño relacional usa SQL Server. El modelo documental inicial se mantiene en Hackolade y el entorno local usa MongoDB 8.0.34 con Docker Compose.

| Ubicación | Contenido |
| --- | --- |
| `03_SQL_Candidato/` | DDL acumulado y sus revisiones. El script vigente es `HackaHub_TB2_Candidato_Correcciones1a4.sql`. |
| `04_Migraciones/` | Incrementales C1–C4 para una base existente. |
| `05_Verificacion/` | Comprobaciones de C1–C4 e inventario del catálogo. |
| `06_Modelos_ERD/` | Modelos lógico y físico editables y sus vistas PNG. |
| `07_Modelo_Documental/` | Modelo documental inicial de Hackolade. |
| `docker/` | Compose, plantilla de variables y guía de MongoDB local. |
| `CONTROL_VERSIONES_TB2.md` | Historial técnico de las correcciones y los modelos. Sus referencias a respaldos y evidencias locales se conservan para la revisión académica. |

## Commits

Usa mensajes breves en español con el formato `tipo(alcance): descripción`. Usa `docs` para documentación, `fix` para correcciones, `feat` para cambios funcionales y `chore` para configuración. Agrupa cada cambio con sus verificaciones y revisa `git diff --cached` antes de confirmar.
