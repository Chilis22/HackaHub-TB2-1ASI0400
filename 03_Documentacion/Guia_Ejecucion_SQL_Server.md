# Guía de ejecución SQL Server

Usa SQL Server 2025, SSMS y sqlcmd en una instancia de laboratorio autorizada. Los ejemplos usan la instancia local predeterminada y autenticación integrada. Ejecuta los comandos sqlcmd desde la carpeta 01_SQL_Server.

1. Crea en SSMS una base nueva y vacía llamada **HackaHub_TB2_Consultas_Academicas**, con intercalación **Modern_Spanish_CI_AS**. Confirma que carece de objetos de usuario. Si el nombre ya está ocupado, usa otra instancia aislada.
2. Ejecuta el [DDL definitivo](../01_SQL_Server/02_Creacion/Crear_Esquema.sql). Espera 18 tablas y 88 restricciones.

~~~powershell
sqlcmd -S localhost -E -b -f 65001 -d HackaHub_TB2_Consultas_Academicas -i 02_Creacion/Crear_Esquema.sql
~~~

3. Prepara una copia de trabajo de [Cargar_Datos.sql](../01_SQL_Server/03_Carga_Datos/Cargar_Datos.sql). Confirma el destino con SELECT DB_NAME() y que las tablas estén vacías. Con autorización, cambia DECLARE @HabilitarCarga BIT = 0; a DECLARE @HabilitarCarga BIT = 1; en esa copia. Ejecuta todo el archivo en una sesión exclusiva, sin transacciones abiertas, con transacciones implícitas desactivadas y sin otros escritores.
4. Ejecuta [Verificar_Carga.sql](../01_SQL_Server/06_Verificacion/Verificar_Carga.sql) en la base académica. Se esperan 187 filas, cero huérfanos y seis resultados consolidados cotejados.
5. Instala la función, los cuatro procedimientos y el trigger. Usa sqlcmd para resolver las directivas de inclusión y detenerte ante errores.

~~~powershell
sqlcmd -S localhost -E -b -f 65001 -d HackaHub_TB2_Consultas_Academicas -i 05_Objetos_SQL/Instalar_Objetos.sql
~~~

6. Ejecuta por separado las quince consultas del [catálogo](Catalogo_Consultas.md) con la base académica seleccionada. SQL-03, 06, 09 y 15 dependen de sus respectivos procedimientos. SQL-12 usa la función, que también usa el procedimiento de SQL-15.
7. Usa las [pruebas de objetos](../01_SQL_Server/06_Verificacion/Pruebas_Objetos.sql), la [regresión de SQL-12](../01_SQL_Server/06_Verificacion/SQL-12_Regresion.sql) y las [pruebas del trigger](../01_SQL_Server/06_Verificacion/Pruebas_Trigger.sql) en el laboratorio. Las modificaciones de prueba del trigger están previstas para revertirse. Comprueba que queden cero transacciones abiertas. La [comparación SQL-07](../01_SQL_Server/06_Verificacion/Comparacion_SQL07.sql) ejecuta las dos variantes y registra estadísticas de IO y tiempo. Los tiempos dependen de la instancia.

Los diagramas originales representan tablas y relaciones. El DDL agrega la restricción de roles documentada en el [diccionario](Diccionario_Datos.md).
