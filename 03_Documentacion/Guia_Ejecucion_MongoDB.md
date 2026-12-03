# Guía de ejecución MongoDB

Usa MongoDB 8.0.34, mongosh y MongoDB Compass en una instancia de laboratorio autorizada. Hackolade permite inspeccionar el modelo editable. Configura tu conexión local y usa una cuenta autorizada sobre la base académica.

1. Confirma que el destino sea nuevo y vacío antes de aplicar los pasos 01 a 08. Si ya existe una base cargada, usa otra instancia para reproducirla.
2. Abre el shell de Compass y ejecuta **por separado** la instrucción de selección.

~~~text
use hackahub_tb2_academica
~~~

3. Ejecuta los comandos de cada [TXT de implementación](../02_MongoDB/02_Implementacion/) en orden. El 01 crea las tres colecciones. Los pasos 02 a 04 instalan validadores strict/error, el 05 crea los índices adicionales y los pasos 06 a 08 cargan los documentos. Verifica cada respuesta antes de continuar.
4. Ejecuta el paso 09 para comprobar 3 hackathons, 5 proyectos y 14 evaluaciones. Se esperan 3, 4 y 5 índices, respectivamente, y cero documentos fuera de los validadores según la auditoría. Consulta las [verificaciones](../02_MongoDB/05_Verificacion/).
5. Ejecuta los [TXT de consultas](../02_MongoDB/03_Consultas/) en Compass. Confirma la base antes de pegar cada expresión completa. Las diez consultas son de lectura y toArray() muestra todas las filas.

Como alternativa, usa los [archivos JavaScript aprobados](../02_MongoDB/04_Scripts_JS/) mediante mongosh. Con la conexión de laboratorio autorizada, ejecuta cada archivo con --file desde la raíz de la distribución, siguiendo el mismo orden para la implementación.

~~~powershell
mongosh --file "./02_MongoDB/04_Scripts_JS/02_Consultas/MQL-01_Inscripciones_Abiertas.js"
~~~

Consulta el [catálogo](Catalogo_Consultas.md) y el [modelo editable](../02_MongoDB/01_Modelo_Documental/HackaHub_TB2_Modelo_Documental_Final.hck.json).
