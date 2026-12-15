# Godot Devkit

Forma de trabajo para armar cualquier juego en Godot 4 desde Cursor. Trae agentes, reglas, una arquitectura y comandos. Quien programa dirige el juego y escribe el comportamiento. Los agentes facilitan el paso y siguen las reglas del plugin, que son los principios de código.

El contenido es un `.tres`. La regla es un script. La forma es una escena. Un contenido nuevo no toca código que ya anda.

## Características

- **Agentes.** Cada charla usa uno. El líder dice el paso y a quién abrir. El detalle está en [Agentes](#agentes).
- **Reglas para cualquier juego.** Viven en el plugin. No nombran un título, un personaje ni una cifra. Lo que solo vale para un juego va en `.cursor/rules/game/` de ese juego y se versiona con él.
- **Arquitectura.** Contenido, reglas y forma viven separados. Los módulos de la partida emiten señales; la interfaz y el sonido escuchan. La guía está en `.cursor/docs/ARCHITECTURE.md` y el índice de reglas en `.cursor/docs/RULES.md`.
- **Base del proyecto.** `/base` crea las carpetas, el README del juego, las hojas de diseño y copia los scripts de prueba, versión, devlog y captura. Solo si faltan. No pisa lo que ya está.
- **Comandos de chequeo.** Pruebas headless, rutas rotas, fichas que nombran algo inexistente, señales sin oyente, acciones del mapa de entrada, avisos de GDScript, cifras contra el código, capturas, el póster del devlog y el commit armado en el portapapeles. Ninguno escribe la lógica del juego. `/format` acomoda el texto del script solo si `gdformat` está.

## Instalar en Cursor

El repo es un marketplace. El plugin está en `godot-devkit/` y Cursor lo encuentra por `.cursor-plugin/marketplace.json` de la raíz. Trae las reglas, los skills y los agentes. No copia archivos dentro del juego.

Importar el catálogo no instala el plugin. Después, en ese catálogo, **Install** sobre `godot-devkit`. Alcance **Usuario** vale para todos los proyectos de esa cuenta. Alcance **Proyecto** vale para un solo juego. Al terminar, **Developer: Reload Window**.

### Sin clonar, desde el marketplace

1. Customize → Plugins → Add marketplace → From GitHub Repository.
2. Pegá `https://github.com/emanuelbalcazar/godot-devkit`. Eso trae el catálogo.
3. En ese catálogo, Install sobre `godot-devkit`, alcance **Usuario**.
4. **Developer: Reload Window**.

En una cuenta personal, hoy, ese diálogo se cierra y el catálogo queda en cero plugins. El issue sigue abierto. Hasta que cargue, importá la carpeta desde disco.

### Desde la carpeta

Es el mismo camino si clonaste el repo o si ya lo tenías en el disco. Cursor importa esa carpeta. La raíz es la que contiene `.cursor-plugin`.

Si todavía no está en el disco:

```
git clone https://github.com/emanuelbalcazar/godot-devkit.git
```

1. Customize → Plugins → Add marketplace → Import from Disk.
2. Elegí la raíz del repo.
3. En el catálogo `godot-devkit`, Install, alcance **Usuario**.
4. **Developer: Reload Window**.

Cursor carga el commit que importaste. Un archivo sin commit no entra al plugin. Para traer lo último, `git pull` en esa carpeta, volvé a importarla desde disco y recargá la ventana.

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
tools
docs/design
```

También crea, si faltan, `README.md`, `docs/design/DECISIONS.md`, `docs/design/LOG.md`, `.gitignore`, `.cursor/rules/game/` y estos scripts, copiados del plugin:

```
tests/run_tests.ps1
scripts/config/version.gd
scripts/shared/version.gd
tools/devlog.gd
tools/capture.gd
```

`/base` se corre en el juego, no en esta carpeta. Si el archivo ya estaba, no se toca.

3. Seguí con el líder. El paso en curso de cada título está en su `docs/design/LOG.md`.

## Agentes

Cada charla usa un agente. Lo elegís en el selector del chat antes de escribir. Quien programa dirige: dice cómo encarar el juego y escribe el comportamiento. El agente facilita ese paso y sigue las reglas del plugin.

Empezá por `leader`. Cierra cada respuesta con a quién abrir y qué pedirle. Cuando el paso cambia, abrís otra charla con ese agente.

| Agente | Para qué | Qué hace |
|---|---|---|
| `leader` | Al empezar, o cuando no sabés cuál sigue. | Dice el paso y cierra con el agente a abrir. |
| `design` | Cuando hay que cerrar qué es el juego, una regla o una cifra. | La anota en `docs/design/DECISIONS.md`. Si pedís opciones, da una y espera a que elijas. |
| `scenes` | Cuando falta la escena o un nodo. | Arma el `.tscn`. Al abrirlo en Godot se ve solo lo suyo. Deja las funciones en `pass`. |
| `development` | Cuando hay que escribir o entender el comportamiento. | Señala la próxima línea, limpia y correcta. El cuerpo lo escribís vos. |
| `assets` | Cuando pasás un directorio o pedís buscar dibujos y sonidos. | Los importa y los deja listos. Si el nodo ya está, los asienta. |
| `qa` | Cuando pedís probar. | Corre las pruebas y mira la pantalla. El arreglo lo escribís vos. |

## Comandos

En el juego, en el chat de Cursor:

| Comando | Para qué | Qué hace |
|---|---|---|
| `/base` | Al abrir un juego nuevo en Cursor, antes de escribir código. | Crea las carpetas, el README, las hojas de diseño, el `.gitignore` y copia los scripts de prueba, versión, devlog y captura. Solo si faltan. |
| `/commit` | Cuando el cambio ya está en staging y hay que dejar el commit. | Lee ese staging, arma el mensaje y copia `git commit -m '...'` al portapapeles. |
| `/test` | Después de un cambio, para ver si las pruebas siguen pasando. | Corre `tests/run_tests.ps1` sin ventana y dice cuáles pasan. |
| `/sheets` | Cuando se agrega o se mueve una escena, un script o un recurso. | Revisa que cada `res://` exista, que la escena cite un script que está, y que `.tscn` y `.tres` vayan sin BOM. |
| `/catalog` | Cuando una ficha nombra un ataque, un ítem, una misión o una escena. | Lista el nombre que esa ficha cita y no existe en otra ficha ni en un archivo. |
| `/signals` | Cuando algo pasa en la partida y la interfaz o el sonido no se entera. | Lista señales que se emiten y nadie escucha, y conexiones a una señal que ya no está. |
| `/actions` | Cuando una tecla no hace nada, o el mapa tiene acciones de más. | Compara las acciones de `project.godot` con las que leen los scripts. |
| `/format` | Al dejar un script listo para leer. | Lista errores y avisos de GDScript, constantes fuera de `CONSTANT_CASE` y tipos que faltan. Si `gdformat` está, acomoda el texto. |
| `/numbers` | Cuando una cifra de diseño tiene que coincidir con el código. | Contrasta el número cerrado en `docs/design/DECISIONS.md` con lo que hace el código, en un caso conocido. |
| `/capture` | Para mirar la escena principal sin dejar el juego abierto. | Corre `tools/capture.gd` con ventana y guarda la imagen en `docs/captures/`. |
| `/devlog` | Al cerrar una versión que se nota al jugar. | Sube el build en `scripts/config/version.gd`, escribe las novedades y genera el póster en `docs/devlog/`. |
| `/help` | Cuando no sabés qué comando usar. | Lee los skills del plugin y lista cada comando con para qué sirve. |
| `/version` | Para saber qué kit está cargado y qué trajo esa versión. | Imprime la versión del plugin y el resumen de `CHANGELOG.md`. |
| `/caveman` | Para que el resto del chat responda corto. | Acorta las respuestas. El código, las rutas y los números quedan enteros. `normal` o `basta` lo apaga. |

## Qué queda en cada lado

| Dónde | Qué |
|---|---|
| Esta carpeta | El plugin: agentes, reglas, skills y arquitectura. |
| Cursor, alcance de usuario | La instalación. Vale para todos los proyectos. |
| `.cursor/rules/game/` del juego | Reglas que nombran a ese título. Se versionan con el juego. |
| `docs/design/` del juego | Decisiones y bitácora. Otro juego no las hereda. |
| `README.md` del juego | Qué es ese título y dónde están sus hojas. Lo crea `/base` si falta. |
| `tests/`, `tools/` y `scripts/config/version.gd` del juego | Scripts de prueba, captura, devlog y versión. Los copia `/base` si faltan y el juego los versiona. |

## Qué no hace

No crea `project.godot`. No escribe escenas ni la lógica del juego. No corre un commit. No copia el plugin dentro del juego. No pisa una decisión, una bitácora ni un archivo que el juego ya tenía.
