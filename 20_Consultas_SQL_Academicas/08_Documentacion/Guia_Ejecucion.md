# Ejecutar las consultas académicas en SQL Server

El escenario usa SQL Server 2025 y el corte del 27 de noviembre de 2026. Se necesitan SSMS, sqlcmd y acceso a una instancia de laboratorio autorizada para crear bases, hacer backups y restaurarlos. Los comandos usan autenticación de Windows en *localhost*. Ejecute PowerShell desde la raíz del checkout, excepto donde se indica el cambio de carpeta.

## Preparar la base de carga

1. Compruebe que *HackaHub_TB2_Carga_Prueba* y *HackaHub_TB2_Consultas_Academicas* no existan en la instancia elegida. Si alguna existe, utilice una instancia aislada donde estén disponibles ambos nombres.
2. Cree una base vacía llamada *HackaHub_TB2_Carga_Prueba* en SSMS. Haga una copia local del [DDL acumulado C1–C4](../../03_SQL_Candidato/HackaHub_TB2_Candidato_Correcciones1a4.sql) fuera del checkout. En esa copia, cambie únicamente *USE HackaHub;* por *USE [HackaHub_TB2_Carga_Prueba];* y ejecútela completa. Compruebe que quedaron 18 tablas vacías en *dbo* y 88 restricciones.
3. Haga otra copia local del [script de carga v2](../../08_Carga_Datos_SQL/HackaHub_TB2_Carga_Datos_Candidato.sql). Con autorización de carga, cambie solo *DECLARE @HabilitarCarga BIT = 0;* a *DECLARE @HabilitarCarga BIT = 1;*. Seleccione *HackaHub_TB2_Carga_Prueba* y confirme el nombre con *SELECT DB_NAME();*. Ejecute esa copia completa una sola vez en una sesión dedicada, sin transacciones abiertas, con *IMPLICIT_TRANSACTIONS OFF* y sin escritores concurrentes. Conserve las demás guardas y los archivos del checkout.
4. Ejecute el [verificador de carga](../../08_Carga_Datos_SQL/HackaHub_TB2_Verificar_Carga.sql) en la base de carga. Debe confirmar 187 filas, cero huérfanos y seis resultados consolidados correctos. El [plan de carga](../../08_Carga_Datos_SQL/Plan_Carga_Datos_TB2.md) detalla los controles del esquema y los datos.

## Restaurar la copia académica

Ejecute en *master*. Reemplace las rutas de ejemplo por rutas absolutas del servidor con permisos para el servicio de SQL Server. Use un archivo de backup nuevo y compruebe que los archivos de destino aún no existen.

```sql
IF DB_ID(N'HackaHub_TB2_Carga_Prueba') IS NULL
    THROW 51500, N'Falta la base de carga validada.', 1;
IF DB_ID(N'HackaHub_TB2_Consultas_Academicas') IS NOT NULL
    THROW 51500, N'La base académica ya existe.', 1;

BACKUP DATABASE [HackaHub_TB2_Carga_Prueba]
TO DISK = N'C:\ruta\HackaHub_TB2_Carga_Prueba_Academica.bak'
WITH COPY_ONLY, CHECKSUM;

RESTORE FILELISTONLY
FROM DISK = N'C:\ruta\HackaHub_TB2_Carga_Prueba_Academica.bak';
```

Use los valores de la columna *LogicalName* de *RESTORE FILELISTONLY* en las cláusulas *MOVE*. El ejemplo supone un archivo de datos y uno de log con los nombres lógicos predeterminados. Use un *MOVE* por archivo lógico y rutas físicas independientes.

```sql
IF DB_ID(N'HackaHub_TB2_Consultas_Academicas') IS NOT NULL
    THROW 51500, N'La base académica ya existe.', 1;

RESTORE DATABASE [HackaHub_TB2_Consultas_Academicas]
FROM DISK = N'C:\ruta\HackaHub_TB2_Carga_Prueba_Academica.bak'
WITH MOVE N'HackaHub_TB2_Carga_Prueba'
     TO N'C:\ruta\HackaHub_TB2_Consultas_Academicas.mdf',
     MOVE N'HackaHub_TB2_Carga_Prueba_log'
     TO N'C:\ruta\HackaHub_TB2_Consultas_Academicas_log.ldf',
     CHECKSUM, RECOVERY;
```

La restauración conserva datos e identificadores. Compruebe 18 tablas, 187 registros, 88 restricciones y ausencia del trigger técnico en la copia. La [comparación bidireccional](../07_Pruebas/Comparacion_Bidireccional.sql) es una verificación interna de solo lectura. Al ejecutarla desde la copia académica, coteja los valores binarios de las tablas con la base de carga en la misma instancia y debe mostrar cero diferencias por tabla.

## Instalar los objetos y ejecutar las consultas

En PowerShell, cambie a la carpeta académica desde la raíz del repositorio.

```powershell
Set-Location 20_Consultas_SQL_Academicas
sqlcmd -S localhost -E -C -b -f 65001 -d HackaHub_TB2_Consultas_Academicas -i 06_Complementos/Instalar_Objetos.sql
```

Las directivas *:r* del [instalador](../06_Complementos/Instalar_Objetos.sql) resuelven rutas desde *20_Consultas_SQL_Academicas*. El instalador verifica el destino y la ausencia de los objetos antes de crearlos. Ejecútelo una sola vez sobre la copia recién restaurada. Instala cuatro procedimientos, una función escalar y el trigger de control.

En SSMS, abra cada archivo del [catálogo](Catalogo_Consultas.md) en una pestaña independiente. Seleccione *HackaHub_TB2_Consultas_Academicas*, active resultados a cuadrícula con Ctrl+D y ejecute la consulta completa con F5. SQL-03, SQL-06, SQL-09 y SQL-15 invocan procedimientos. SQL-12 llama a la función escalar con un *SELECT*. SQL-15 usa la misma función de SQL-12 para recalcular los puntajes.

## Verificar los objetos en la copia aislada

Desde *20_Consultas_SQL_Academicas*, use conexiones nuevas para estas comprobaciones.

```powershell
sqlcmd -S localhost -E -C -b -f 65001 -d HackaHub_TB2_Consultas_Academicas -i 07_Pruebas/Comparacion_Bidireccional.sql
sqlcmd -S localhost -E -C -b -f 65001 -d HackaHub_TB2_Consultas_Academicas -i 07_Pruebas/Pruebas_Objetos.sql
sqlcmd -S localhost -E -C -b -f 65001 -d HackaHub_TB2_Consultas_Academicas -i 07_Pruebas/SQL-12_Regresion.sql
```

El ejemplo de SQL-12 devuelve 79.000000 para el ID 1. La regresión conserva dos evaluaciones completas y dos casos que devuelven NULL, una evaluación parcial y una inexistente. Compare SQL-05 y SQL-06 con los cortes 2026-11-27, 2026-11-26 y 1900-01-01 cambiando la fecha en pestañas o copias de trabajo. Se esperan 5, 5 y 0 filas en ambos enfoques.

Ejecute el [script del trigger](../07_Pruebas/Pruebas_Trigger.sql) una vez por caso. Cada llamada abre una conexión independiente. Los casos válidos revierten los cambios temporales y los tres rechazos deben devolver el error 51520.

```powershell
foreach ($caso in 'valido', 'no_op', 'observacion', 'cerrada', 'resultado', 'mixto') {
    sqlcmd -S localhost -E -C -b -f 65001 -d HackaHub_TB2_Consultas_Academicas -i 07_Pruebas/Pruebas_Trigger.sql -v "CASO=$caso"
}
```

Compruebe las salidas y vuelva a ejecutar la comparación bidireccional desde una conexión nueva. Deben conservarse 187 filas, incluidas 25 calificaciones, siete registros históricos y seis resultados. Compruebe que *@@TRANCOUNT* sea cero. El trigger controla cambios efectivos de puntaje mediante *UPDATE*. SQL-14 consulta el historial existente.
