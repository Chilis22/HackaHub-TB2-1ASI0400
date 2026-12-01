# Guía de ejecución posterior · Etapa 4B

Ejecutar únicamente con autorización efectiva del arquitecto y acceso exclusivo de escritura a la base de prueba durante toda la sesión. Usar mongosh con acceso a MongoDB 8.0.34 y permisos para crear colecciones e índices, insertar, leer y retirar individualmente los documentos de prueba. Iniciar PowerShell dentro de `13_Implementacion_MongoDB`. Las rutas de `load()` y los JSON son relativas a esa carpeta.

Para el entorno local, usar el puerto 27020, la base `hackahub_tb2_prueba` y la base de autenticación configurada. El ejemplo usa autenticación contra `admin` con solicitud interactiva de contraseña. Introducir el usuario autorizado y la contraseña local cuando corresponda. Evitar incluir la contraseña en argumentos, historial o registros.

```powershell
$usuario = Read-Host 'Usuario MongoDB autorizado'
$conexion = @('mongodb://127.0.0.1:27020/hackahub_tb2_prueba', '--norc',
              '--authenticationDatabase', 'admin', '--username', $usuario)
$pasos = @(
    @('CREAR_COLECCIONES_4B', 'scripts/01_Crear_Colecciones.js'),
    @('CREAR_INDICES_4B', 'scripts/02_Crear_Indices.js'),
    @('INSERTAR_LOTE_4B', 'scripts/03_Insertar_Documentos.js'),
    @('', 'scripts/04_Verificar_Datos.js'),
    @('PROBAR_VALIDADORES_4B', 'scripts/05_Probar_Validadores.js'),
    @('', 'scripts/04_Verificar_Datos.js')
)
try {
    foreach ($paso in $pasos) {
        $env:HACKAHUB_TB2_AUTORIZACION = $paso[0]
        & mongosh @conexion --file $paso[1] --password
        if ($LASTEXITCODE -ne 0) { throw "Detener tras $($paso[1])" }
    }
} finally {
    Remove-Item Env:HACKAHUB_TB2_AUTORIZACION -ErrorAction SilentlyContinue
}
```

01 exige una base sin colecciones. 02 exige las tres colecciones exactas con sus validadores, vacías y solo con el índice `_id_`. 03 comprueba validadores, índices y contenido antes de escribir. 04 realiza lecturas. 05 exige el lote íntegro, registra el resultado esperado por caso y elimina únicamente cada ObjectId de prueba cuya inserción confirmó. El 04 final verifica otra vez el lote y tamaños.

## Ante un fallo

- **01 o 02 parciales**. Detenerse y guardar los mensajes. Inspeccionar en solo lectura `getCollectionInfos()` y `getIndexes()`. Los scripts bloquean el reintento automático si existen objetos. El arquitecto debe autorizar cómo completar exclusivamente los objetos faltantes o cómo disponer de una base de prueba vacía. No aplicar limpiezas automáticas.
- **03 parcial**. Inspeccionar las colecciones, los ObjectId y el error. 03 admite reanudación solo si cada documento ya presente respeta el validador y coincide íntegramente con el lote. Con autorización específica, ejecutar solo 03 con `HACKAHUB_TB2_AUTORIZACION=INSERTAR_LOTE_4B` y `HACKAHUB_TB2_REANUDAR=LOTE_VERIFICADO_4B`. Retirar ambas variables al terminar. Los ObjectId son reproducibles y se insertan únicamente los faltantes en orden de dependencias. Continuar con 04 tras el éxito.
- **05 interrumpido**. Registrar el ObjectId mostrado en el error, inspeccionarlo individualmente y obtener autorización para corregir cualquier residuo. El control inicial de 05 bloquea nuevas pruebas mientras detecte diferencias. Ejecutar 04 para confirmar el lote antes de reanudar.
- **Concurrencia**. El lote se prepara para una ventana exclusiva. Las comprobaciones e inserciones no forman una única transacción. MongoDB autónomo no ofrece rollback global para estas operaciones.

## Archivos auxiliares

- `scripts/comun.js` carga validadores, materializa los tipos BSON explícitos y aplica protecciones.
- `scripts/integridad.js` comprueba referencias, reglas de negocio y resultados.
- `scripts/casos.js` define las mutaciones controladas de pruebas.
- `validadores/validadores.json`, `validadores/indices.json` y `datos/lote_bson.ejson` son entradas locales de ejecución. No requieren paquetes npm ni conexión SQL.
- `node verificaciones/estatica.cjs` repite la auditoría local y no carga los cinco puntos de entrada. `verificaciones/preparar_fuente.py` reproduce la preparación desde los archivos aprobados y el SQL de prueba en modo SELECT. Este último requiere Python y sqlcmd y se usa solo para auditoría de origen, fuera de la carga nativa.

