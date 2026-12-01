# Guía de reproducción de la implementación 4C

La secuencia requiere una instancia MongoDB 8.0.34 autónoma con la configuración aprobada, Docker Desktop operativo y una base definitiva ausente. La ejecución ya registrada dejó la base implementada. Para revisarla, abrir MongoDB Compass en `127.0.0.1:27020`, seleccionar la autenticación local y expandir `hackahub_tb2`.

Desde la raíz del proyecto, el preparador verifica el manifiesto de 4B y reproduce las copias controladas. El ZIP incluye esas copias listas para auditar. El proceso de carga usa únicamente los archivos empaquetados.

```powershell
python 15_Implementacion_MongoDB_Final/preparar_copias.py
$d = '15_Implementacion_MongoDB_Final'
$n = 'hackahub-tb2-mongodb-1'
$ruta = '/tmp/hackahub-tb2-4c'
docker exec $n mkdir $ruta
if ($LASTEXITCODE -ne 0) { throw 'Usar una ruta de trabajo nueva y ajustar el iniciador' }
foreach ($item in @('scripts','datos','validadores','entrada_mongosh.js','observador.js')) {
    docker cp "$d/$item" "${n}:${ruta}/"
    if ($LASTEXITCODE -ne 0) { throw "Copia incompleta en $item" }
}
```

Contrastar `sha256sum` de las copias ejecutables dentro del contenedor con [el manifiesto verificado](evidencias/SHA256_Copia_Contenedor.txt). Con autorización 4C y una ventana exclusiva de escritura, ejecutar:

```powershell
try {
    $env:HACKAHUB_TB2_EJECUTAR = 'IMPLEMENTACION_DEFINITIVA_4C'
    & "./$d/ejecutar_4c.ps1"
} finally {
    Remove-Item Env:HACKAHUB_TB2_EJECUTAR -ErrorAction SilentlyContinue
}
```

El iniciador abre la sesión en `hackahub_tb2` y toma las credenciales del entorno preexistente del contenedor. Cada token se entrega solo al proceso de su paso. El preflight comprueba la versión, el modo autónomo, la ausencia de la base definitiva y registra la instantánea de prueba. La secuencia crea colecciones con validadores, crea índices, carga el lote y verifica. La comparación final consulta ambas bases en modo lectura.

Si falla cualquier paso, conservar los registros y detenerse. La instancia autónoma puede conservar operaciones parciales. Antes de reanudar, el arquitecto debe revisar el estado en lectura y autorizar el procedimiento. Evitar volver a ejecutar la secuencia completa sobre una base ya existente.

