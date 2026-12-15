# Plugin de desarrollo de videojuegos

Reglas generales para armar cualquier juego en Godot 4. No son de un título. Están en el plugin, en `godot-devkit/rules/`. Esta hoja y la arquitectura viven en `.cursor/docs/` de este repo. El `docs/` de cada juego es solo de ese título.

Cada juego tiene, en su carpeta, lo que es solo suyo: `docs/design/DECISIONS.md`, `docs/design/LOG.md` y las reglas de `.cursor/rules/game/`. Otro juego no las hereda. `/base` crea la documentación vacía si falta y no la pisa si ya está. Las reglas de `.cursor/rules/game/` se versionan con el juego. El plugin no se copia ahí.

Las reglas de `godot-devkit/rules/` son del plugin. Valen para cualquier juego. No nombran un título, un personaje ni una escena de un juego.

El contenido es un `.tres`. La regla es un script. La forma es una escena. Un contenido nuevo no toca código que ya anda.

| Regla | Obliga a |
|---|---|
| [solid](../../godot-devkit/rules/solid.mdc) | Un enemigo o un ítem nuevo no toca scripts existentes. La herencia es solo para una forma de comportamiento |
| [modular](../../godot-devkit/rules/modular.mdc) | Un script, una temática. Cada carpeta de `scripts/` tiene un solo uso |
| [organization](../../godot-devkit/rules/organization.mdc) | Cada cosa tiene un solo lugar y se encuentra por la carpeta y el nombre |
| [data](../../godot-devkit/rules/data.mdc) | Un enemigo o un ítem nuevo es una ficha. Un `if` no nombra un tipo |
| [generic](../../godot-devkit/rules/generic.mdc) | Una regla vale para cualquier juego. Si el juego crece, no se reescribe |
| [tres](../../godot-devkit/rules/tres.mdc) | Cada dato se evalúa para un `.tres` y se avisa. La ficha no se crea sola |
| [nodes](../../godot-devkit/rules/nodes.mdc) | El nodo y el recurso quedan configurados. El nombre dice el tipo |
| [names](../../godot-devkit/rules/names.mdc) | Los identificadores van en inglés. La documentación queda en español |
| [docs](../../godot-devkit/rules/docs.mdc) | La documentación del juego vive en `docs/`. La del plugin, en `.cursor/docs/` |
| [scenes](../../godot-devkit/rules/scenes.mdc) | La forma se edita en la escena. El script solo da función |
| [comments](../../godot-devkit/rules/comments.mdc) | Encabezado `##`, tipos, y comentario solo de lo que no se lee solo |
| [validation](../../godot-devkit/rules/validation.mdc) | Una ficha rota se ve al arrancar. `/test` corre solo si se pide |
| [commits](../../godot-devkit/rules/commits.mdc) | `/commit` copia el comando. Nadie lo ejecuta |
| [leader](../../godot-devkit/rules/leader.mdc) | Cada charla usa un agente. Cada uno hace su parte y no la del otro |

`project.godot` lo crea Godot. El plugin se instala en Cursor y no se copia dentro del juego. `/base` exige que el proyecto ya esté. Crea la base de carpetas, el README, la documentación que falte y el runner de pruebas. No pisa lo que ya está. Las decisiones y la bitácora se escriben en ese juego.

El líder está en [`godot-devkit/agents/leader.md`](../../godot-devkit/agents/leader.md). Los scripts los escribe quien programa. El paso en curso está en la bitácora del juego, no en el plugin.

| Agente | Hace |
|---|---|
| [design](../../godot-devkit/agents/design.md) | Cierra las decisiones en `docs/design/DECISIONS.md` |
| [development](../../godot-devkit/agents/development.md) | Explica el código y señala la próxima línea |
| [assets](../../godot-devkit/agents/assets.md) | Trae el dibujo o el sonido y lo deja listo en su carpeta |
| [designer](../../godot-devkit/agents/designer.md) | Lo asienta en el nodo que ya colocó quien programa |
| [qa](../../godot-devkit/agents/qa.md) | Corre las pruebas y mira la pantalla |

Comandos, en cualquier juego. No escriben la lógica. `/format` acomoda el texto del script solo si `gdformat` está.

| Comando | Hace |
|---|---|
| `/base` | Prepara carpetas, documentación y copia los scripts de prueba, versión, devlog y captura si faltan |
| `/commit` | Arma el commit del staging y lo copia al portapapeles |
| `/test` | Corre las pruebas headless |
| `/sheets` | Revisa que cada `res://` exista y que `.tscn` y `.tres` vayan sin BOM |
| `/catalog` | Lista un nombre que una ficha cita y no existe |
| `/signals` | Lista señales sin oyente y conexiones a una señal que ya no está |
| `/actions` | Compara el mapa de entrada con lo que leen los scripts |
| `/names` | Lista carpetas, archivos e identificadores que no están en inglés |
| `/format` | Lista errores y avisos de GDScript, constantes fuera de `CONSTANT_CASE` y tipos que faltan. Formatea si `gdformat` está |
| `/references` | Lista quién cita una ruta que se movió |
| `/uid` | Lista `.uid` que faltan o quedaron solos |
| `/import` | Importa el proyecto para que una clase nueva exista |
| `/numbers` | Contrasta una cifra cerrada con el código |
| `/capture` | Corre `tools/capture.gd` y guarda la escena principal en `docs/captures/` |
| `/devlog` | Sube la compilación, actualiza las novedades y genera el póster |
| `/help` | Lee los skills del plugin y lista los comandos |
| `/version` | Imprime la versión del kit y el resumen de esa versión |

La hoja en blanco de un juego es [TEMPLATE.md](TEMPLATE.md). La bitácora en blanco es [TEMPLATE-LOG.md](TEMPLATE-LOG.md). Lo que ya es de un título vive en `docs/` de ese juego.
