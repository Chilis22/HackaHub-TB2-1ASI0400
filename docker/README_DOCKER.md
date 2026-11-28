# HackaHub TB2 · MongoDB con Docker Compose

Entorno local de HackaHub — InnovaCore para el curso UPC **1ASI0400**. Requiere Docker con motor de contenedores Linux y el comando `docker compose`. Ejecuta los comandos desde la carpeta `docker` de HackaHub. Todos seleccionan el proyecto `hackahub-tb2` y su servicio `mongodb`.

## Reconstruir en otra computadora

1. Copia `compose.yaml`, `.env.example`, `.gitignore` y este README. Docker descargará la imagen oficial de MongoDB 8.0.34 fijada por digest si falta en el equipo.
2. Comprueba que el puerto local `27020` y los nombres `hackahub-tb2`, `hackahub-tb2-net` y `hackahub-tb2-mongodb-data` estén libres.
3. Copia `.env.example` a `.env`. Completa los valores de las dos variables con un usuario local nuevo y una contraseña aleatoria generada con un gestor de contraseñas. Usa caracteres alfanuméricos y una contraseña de al menos 32 caracteres para simplificar la configuración. Conserva el `.env` en ese equipo y fuera de Git y del ZIP complementario.
4. Ejecuta el comando de inicio. Docker Compose creará la red y el volumen de HackaHub. La imagen crea el usuario administrativo en `admin` al inicializar el volumen vacío. Para reutilizar un volumen inicializado, conserva las credenciales que se crearon con él. [Imagen oficial de MongoDB](https://hub.docker.com/_/mongo)

## Iniciar, verificar y detener

```powershell
docker compose -p hackahub-tb2 -f compose.yaml --env-file .env up -d --wait mongodb
docker compose -p hackahub-tb2 -f compose.yaml --env-file .env ps mongodb
docker compose -p hackahub-tb2 -f compose.yaml --env-file .env stop mongodb
```

Ejecuta el comando de inicio para volver a usar el servicio después de detenerlo. `stop` conserva el volumen `hackahub-tb2-mongodb-data`. Los archivos persistentes de MongoDB están en `/data/db`.

## Conectarse desde MongoDB Compass

1. Crea una conexión con `mongodb://127.0.0.1:27020/?authSource=admin&directConnection=true`.
2. En las opciones avanzadas de autenticación, elige **Username/Password**, indica **admin** como base de autenticación e introduce el usuario y la contraseña del `.env` local.
3. Pulsa **Connect**. En la sustentación puedes mostrar la conexión activa y el servidor sin abrir el archivo local de credenciales. [Conexión en Compass](https://www.mongodb.com/docs/compass/connect/) · [Opciones de autenticación](https://www.mongodb.com/docs/compass/connect/advanced-connection-options/authentication-connection/)

## Ejecutar mongosh y demostrar persistencia

Abre la shell desde PowerShell. `mongosh` solicitará la contraseña de forma interactiva.

```powershell
$usuario = Read-Host 'Usuario local de HackaHub'
docker compose -p hackahub-tb2 -f compose.yaml --env-file .env exec mongodb mongosh --authenticationDatabase admin --username $usuario
```

En la shell, ejecuta comprobaciones de lectura.

```javascript
db.adminCommand({ ping: 1 })
db.version()
```

Para la demostración, muestra el estado `healthy` en Compose, conecta Compass y ejecuta los comandos de lectura en `mongosh`. Sal de la shell antes de reiniciar exclusivamente HackaHub.

```powershell
docker compose -p hackahub-tb2 -f compose.yaml --env-file .env restart mongodb
docker compose -p hackahub-tb2 -f compose.yaml --env-file .env ps mongodb
```

Cuando el estado vuelva a `healthy`, vuelve a iniciar sesión con el mismo usuario y repite el `ping`. El usuario administrativo persiste en el volumen y permite demostrar la persistencia sin crear colecciones ni documentos del proyecto.
