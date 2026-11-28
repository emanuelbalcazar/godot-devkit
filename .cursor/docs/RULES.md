# Plugin de desarrollo de videojuegos

Reglas generales para armar cualquier juego en Godot 4. No son de un título. Viven en `.cursor/docs/`, junto con la arquitectura. `/start` no las vuelve a copiar. El `docs/` de cada juego es solo de ese título.

Cada juego tiene, en su carpeta, lo que es solo suyo: `docs/design/DECISIONS.md`, `docs/design/LOG.md` y las reglas de `.cursor/rules/game/`. Otro juego no las hereda. `/start` crea la documentación vacía si falta y no la pisa si ya está. `.cursor/` no se versiona: ni la copia del plugin ni las reglas del título.

Las reglas de `.cursor/rules/` son del plugin. Valen para cualquier juego. No nombran un título, un personaje ni una escena de un juego.

El contenido es un `.tres`. La regla es un script. La forma es una escena. Un contenido nuevo no toca código que ya anda.

| Regla | Obliga a |
|---|---|
| [solid](../rules/solid.mdc) | Una responsabilidad por script, extender sin modificar, señales en vez de llamadas a la pantalla |
| [modular](../rules/modular.mdc) | Una temática por archivo, carpetas por tema, partir al mezclar |
| [organization](../rules/organization.mdc) | Cada cosa tiene un solo lugar y se encuentra por la carpeta y el nombre |
| [data](../rules/data.mdc) | Fichas, config, y un `if` que no nombra un tipo |
| [generic](../rules/generic.mdc) | Una regla no nombra el estado del proyecto. Si crece el juego, no se reescribe |
| [tres](../rules/tres.mdc) | Siempre evaluar si un dato va en un `.tres` y avisar. No crearlo |
| [nodes](../rules/nodes.mdc) | El nodo y el recurso quedan configurados, y el nombre dice el tipo |
| [names](../rules/names.mdc) | Todo nombre va en inglés |
| [docs](../rules/docs.mdc) | La documentación del juego vive en `docs/`. El README queda en la raíz |
| [scenes](../rules/scenes.mdc) | La forma en el editor; el script solo da función |
| [comments](../rules/comments.mdc) | Encabezado `##`, tipos, y comentario solo de lo que no se lee solo |
| [validation](../rules/validation.mdc) | Las pruebas cubren lo importante y se corren si se piden |
| [commits](../rules/commits.mdc) | `/commit` lee el staging, arma el mensaje y copia el comando. Nadie lo ejecuta |

`project.godot` lo crea Godot. `install.cmd` recibe la carpeta donde buscar, recorre sus subcarpetas y copia el plugin en cada juego. No crea `project.godot`. `/start` exige que el proyecto y el plugin ya estén. Crea la base de carpetas, el README, la documentación que falte y el runner de pruebas. No pisa lo que ya está y no reinstala el plugin. Las decisiones y la bitácora se escriben en ese juego.

El líder está en [`.cursor/agents/leader.md`](../agents/leader.md). Los scripts los escribe quien programa. El paso en curso está en la bitácora del juego, no en el plugin.

| Agente | Hace |
|---|---|
| [design](../agents/design.md) | Cierra las decisiones en `docs/design/DECISIONS.md` |
| [development](../agents/development.md) | Explica el código y señala la próxima línea |
| [assets](../agents/assets.md) | Trae el dibujo o el sonido y lo deja listo en su carpeta |
| [designer](../agents/designer.md) | Lo asienta en el nodo que ya colocó quien programa |
| [qa](../agents/qa.md) | Corre las pruebas y mira la pantalla |

Comandos, en cualquier juego. No escriben la lógica. `/format` acomoda el texto del script solo si `gdformat` está.

| Comando | Hace |
|---|---|
| `/start` | Prepara la base de carpetas, la documentación y las herramientas de un proyecto que Godot ya creó |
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
| `/capture` | Saca capturas si el juego ya tiene ese script |

La hoja en blanco de un juego es [TEMPLATE.md](TEMPLATE.md). La bitácora en blanco es [TEMPLATE-LOG.md](TEMPLATE-LOG.md). Lo que ya es de un título vive en `docs/` de ese juego.
