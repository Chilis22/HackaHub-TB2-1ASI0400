# Validación de la carga relacional v2 · HackaHub TB2

**Etapa 2B aprobada por el arquitecto.** Se ejecutó el DML v2 una sola vez sobre `HackaHub_TB2_Carga_Prueba`, una base aislada con el esquema C1–C4.

| Comprobación | Resultado |
| --- | --- |
| Filas cargadas | 187 en las 18 tablas |
| Restricciones | 88 en total. Las 29 FK y los 14 CHECK estaban habilitados y eran confiables |
| Integridad referencial | 29 comprobaciones con cero filas huérfanas |
| Resultados consolidados | Los seis puntajes coincidieron con el recálculo |
| Verificador v2 | Finalizó correctamente |
| Estado de la sesión | Cero transacciones abiertas al finalizar |
| Base original | El catálogo de HackaHub coincidió en las lecturas anterior y posterior |

El candidato publicado es la copia v2 aprobada y conserva `DECLARE @HabilitarCarga BIT = 0;`. El verificador y el plan también se preservan tal como fueron aprobados. [DML v2](HackaHub_TB2_Carga_Datos_Candidato.sql) · [Verificador](HackaHub_TB2_Verificar_Carga.sql) · [Plan](Plan_Carga_Datos_TB2.md)
