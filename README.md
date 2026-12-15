# Godot Devkit

Forma de trabajo para armar cualquier juego en Godot 4 desde Cursor. Trae agentes, reglas, una arquitectura y comandos. No es un juego y no escribe el código del título: eso lo escribe quien programa, en la carpeta de ese juego.

El contenido es un `.tres`. La regla es un script. La forma es una escena. Un contenido nuevo no toca código que ya anda.

## Características

- **Agentes.** Cada uno tiene un rol y no se sale de él. El líder dice el paso. Diseño cierra decisiones. Desarrollo señala la próxima línea. Assets deja el dibujo o el sonido en su carpeta. Designer lo asienta en el nodo que ya está. QA corre las pruebas cuando se lo piden y mira la pantalla.
- **Reglas para cualquier juego.** Viven en el plugin. No nombran un título, un personaje ni una cifra. Lo que solo vale para un juego va en `.cursor/rules/game/` de ese juego y se versiona con él.
- **Arquitectura.** Contenido, reglas y forma viven separados. Los módulos de la partida emiten señales; la interfaz y el sonido escuchan. La guía está en `.cursor/docs/ARCHITECTURE.md` y el índice de reglas en `.cursor/docs/RULES.md`.
- **Base del proyecto.** `/base` crea las carpetas, el README del juego, las hojas de diseño y el runner de pruebas. Solo si faltan. No pisa lo que ya está.
- **Comandos de chequeo.** Pruebas headless, rutas rotas, fichas que nombran algo inexistente, señales sin oyente, acciones del mapa de entrada, nombres fuera del inglés, avisos de GDScript, `.uid` sueltos, cifras contra el código, y el commit armado en el portapapeles. Ninguno escribe la lógica del juego. `/format` acomoda el texto del script solo si `gdformat` está.

## Instalar en Cursor

El repo es un plugin. Con alcance de usuario se instala una vez y queda en el IDE para todos los proyectos. Trae las reglas, los skills y los agentes. No copia archivos dentro del juego.

1. En Cursor: Customize → Plugins → Add marketplace → From GitHub Repository.
2. Pegá `https://github.com/emanuelbalcazar/godot-devkit`. Eso trae el catálogo, no instala el plugin.
3. En ese catálogo, instalá `godot-devkit` con alcance **Usuario**.
4. **Developer: Reload Window**.

Para un solo juego, el mismo install con alcance de proyecto.

Las reglas llegan en Always. En un repo que no es un juego de Godot, apagalas desde Customize.

## Uso

1. Creá el proyecto en Godot. Eso escribe `project.godot`. Este plugin no lo crea.
2. Abrí el juego en Cursor y corré `/base`. Prepara la base si falta:

```
assets/audio
resources/enemies  resources/items
scenes/enemies  scenes/player  scenes/ui
scripts/autoload  scripts/config  scripts/data  scripts/game
scripts/enemies  scripts/player  scripts/shared  scripts/ui  scripts/audio
tests
docs/design
```

También crea, si faltan, `README.md`, `docs/design/DECISIONS.md`, `docs/design/LOG.md`, `.gitignore`, `tests/run_tests.ps1` y `.cursor/rules/game/`. `/base` se corre en el juego, no en esta carpeta.

3. Seguí con el líder. El paso en curso de cada título está en su `docs/design/LOG.md`.

## Comandos

En el juego, en el chat de Cursor:

| Comando | Hace |
|---|---|
| `/base` | Prepara carpetas, documentación y el runner de pruebas. No pisa lo que ya está. |
| `/commit` | Lee el staging, arma el mensaje y copia `git commit -m '...'` al portapapeles. No lo ejecuta. |
| `/test` | Corre las pruebas headless y dice cuáles pasan. No arregla el juego. |
| `/sheets` | Revisa que cada `res://` exista y que `.tscn` y `.tres` vayan sin BOM. |
| `/catalog` | Lista un nombre que una ficha cita y no existe. |
| `/signals` | Lista señales sin oyente y conexiones a una señal que ya no está. |
| `/actions` | Compara el mapa de entrada con lo que leen los scripts. |
| `/names` | Lista carpetas, archivos e identificadores que no están en inglés. |
| `/format` | Lista errores y avisos de GDScript, constantes fuera de `CONSTANT_CASE` y tipos que faltan. Formatea si `gdformat` está. |
| `/references` | Lista quién cita una ruta que se movió. |
| `/uid` | Lista `.uid` que faltan o quedaron solos. |
| `/import` | Importa el proyecto para que un `class_name` nuevo exista. |
| `/numbers` | Contrasta una cifra cerrada con el código. |
| `/capture` | Saca capturas si el juego ya tiene ese script. |
| `/devlog` | Sube la compilación, actualiza las novedades y genera el póster. No lo sube a git. |

## Qué queda en cada lado

| Dónde | Qué |
|---|---|
| Esta carpeta | El plugin: agentes, reglas, skills y arquitectura. |
| Cursor, alcance de usuario | La instalación. Vale para todos los proyectos. |
| `.cursor/rules/game/` del juego | Reglas que nombran a ese título. Se versionan con el juego. |
| `docs/design/` del juego | Decisiones y bitácora. Otro juego no las hereda. |
| `README.md` del juego | Qué es ese título y dónde están sus hojas. Lo crea `/base` si falta. |

## Qué no hace

No crea `project.godot`. No escribe escenas, scripts ni recursos del juego. No corre un commit. No copia el plugin dentro del juego. No pisa una decisión, una bitácora ni un archivo que el juego ya tenía.
