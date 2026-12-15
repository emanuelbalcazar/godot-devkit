---
name: base
description: >-
  Prepara la base de carpetas, la documentación y los scripts de prueba,
  versión, devlog y captura de un proyecto que Godot ya creó. Copia esos
  scripts del plugin si faltan. No crea project.godot y no pisa lo que ya está.
  Se usa con /base.
disable-model-invocation: true
---

# Base

Deja el proyecto listo para programar. No crea escenas ni la lógica del juego. No copia el plugin: las reglas, los skills y los agentes ya están en Cursor. Los scripts de prueba, versión, devlog y captura ya están en el plugin: se copian si faltan y no se reescriben.

1. Si en esta carpeta está `.cursor-plugin/plugin.json`, pará. `/base` se corre en el juego.
2. Si falta `project.godot`, o el archivo no tiene `config_version`, pará y decilo. No lo crees. Lo crea Godot.
3. El nombre del juego sale de `config/name="..."` en `project.godot`. Si no está, es el nombre de la carpeta.
4. Creá estas carpetas solo si faltan: `assets/audio`, `resources/enemies`, `resources/items`, `scenes/enemies`, `scenes/player`, `scenes/ui`, `scripts/autoload`, `scripts/config`, `scripts/data`, `scripts/game`, `scripts/enemies`, `scripts/player`, `scripts/shared`, `scripts/ui`, `scripts/audio`, `tests`, `tools`, `docs/design`, `.cursor/rules/game`.
5. Si el archivo ya estaba, no se toca. Una carpeta que el juego sumó (`levels`, `quests`, `world`) se queda. Escribí en UTF-8 sin BOM.

`README.md`, con `{{NOMBRE}}` reemplazado:

```markdown
# {{NOMBRE}}

Juego en Godot 4.

Qué es y qué quedó cerrado está en `docs/design/DECISIONS.md`. El paso en curso está en `docs/design/LOG.md`.

Las carpetas de trabajo son `assets`, `resources`, `scenes`, `scripts` y `tests`. Las pruebas se corren con `tests/run_tests.ps1`.
```

`docs/design/DECISIONS.md`:

```markdown
# Decisiones

Esto es el juego: qué es, qué se siente y qué queda cerrado. No dice en qué archivo vive cada cosa. El código se escribe aparte y esta hoja es lo que no se pierde.

Cuando una cifra de acá cambie, se cambia acá primero.

## Qué es

El nombre del juego. El género, la cámara y la escala del pixel.

## Loop

Qué hace quien juega en una vuelta completa, desde que entra hasta que guarda.

## Qué quedó cerrado

Reglas que ya no se rediscuten en cada paso.

## Qué quedó escrito y no cerrado

Ideas que todavía no se juegan.
```

`docs/design/LOG.md`:

```markdown
# Bitácora

Esto es solo de este juego. Otro juego tiene la suya. Acá se registra una característica del juego ya terminada: qué se hizo y qué se vio al probarlo. Un avance chico o intermedio queda en el commit. Qué es el juego vive en `docs/design/DECISIONS.md`.

## Paso en curso

Todavía no hay uno. El primero es un nodo 2D vacío como escena principal. F5 abre una ventana vacía, sin error.

## Hecho

Nada todavía.
```

`.gitignore`:

```gitignore
.godot/
.import/
export.cfg
export_presets.cfg

.DS_Store
Thumbs.db

docs/devlog/*.png
docs/captures/*.png
```

6. Los scripts viven en el plugin, en `shared/`, con la misma ruta que van a tener en el juego. Copiá el archivo tal cual. No lo reescribas. Si el destino ya existe, no se toca.

| En el plugin | En el juego |
|---|---|
| `shared/tests/run_tests.ps1` | `tests/run_tests.ps1` |
| `shared/scripts/config/version.gd` | `scripts/config/version.gd` |
| `shared/scripts/shared/version.gd` | `scripts/shared/version.gd` |
| `shared/tools/devlog.gd` | `tools/devlog.gd` |
| `shared/tools/capture.gd` | `tools/capture.gd` |

7. En cada carpeta de la lista que haya quedado vacía, creá `.gitkeep`. Si ya tiene algo, no.
8. Decí qué creó y qué ya estaba. Un archivo por renglón, con una línea en blanco entre uno y otro. No uses lista de markdown.
9. El paso que sigue lo marca el líder: un nodo 2D vacío como escena principal, F5, ventana vacía.
