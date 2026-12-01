$ErrorActionPreference='Stop'
$n='hackahub-tb2-mongodb-1'
$containerDir='/tmp/hackahub-tb2-4c'
$uri='mongodb://127.0.0.1:27017/hackahub_tb2?directConnection=true'
$evidence=Join-Path $PSScriptRoot 'evidencias'
if($env:HACKAHUB_TB2_EJECUTAR -cne 'IMPLEMENTACION_DEFINITIVA_4C'){throw 'Falta autorización de ejecución 4C'}
function Invoke-Paso($entry,$log,$token='',$mode='') {
    $session=@('-e',"HH_ENTRY=$entry",'-e',"HH_OBSERVACION=$mode")
    if($token){$session+=@('-e',"HACKAHUB_TB2_AUTORIZACION=$token")}
    $output=docker exec @session -w $containerDir $n mongosh $uri --norc --quiet --file entrada_mongosh.js 2>&1
    $code=$LASTEXITCODE
    $output | ForEach-Object {"$_"} | Set-Content (Join-Path $evidence $log)
    "$entry $mode -> $code" | Add-Content (Join-Path $evidence 'Codigos_Salida.txt')
    if($code -ne 0){throw "Secuencia detenida tras $entry $mode"}
}
Invoke-Paso 'observador.js' 'Preflight_Ejecucion.txt' '' 'preflight'
Invoke-Paso 'scripts/01_Crear_Colecciones.js' '01_Crear_Colecciones.txt' 'CREAR_COLECCIONES_4C'
Invoke-Paso 'scripts/02_Crear_Indices.js' '02_Crear_Indices.txt' 'CREAR_INDICES_4C'
Invoke-Paso 'scripts/03_Insertar_Documentos.js' '03_Insertar_Documentos.txt' 'INSERTAR_LOTE_4C'
Invoke-Paso 'scripts/04_Verificar_Datos.js' 'Verificacion_Integridad_Final.txt'
Invoke-Paso 'observador.js' 'Inventario_Colecciones_Final.txt' '' 'colecciones'
Invoke-Paso 'observador.js' 'Inventario_Validadores_Final.txt' '' 'validadores'
Invoke-Paso 'observador.js' 'Inventario_Indices_Final.txt' '' 'indices'
Invoke-Paso 'observador.js' 'Comparacion_Servidor.ejson' '' 'comparar'

