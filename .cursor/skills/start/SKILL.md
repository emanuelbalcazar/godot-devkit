---
name: start
description: >-
  Prepara la base de carpetas, la documentación y las herramientas de un
  proyecto que Godot ya creó. No crea project.godot, no reinstala el plugin y
  no pisa lo que ya está. Se usa con /start.
disable-model-invocation: true
---

# Iniciar

El plugin ya está en el juego. Este comando no lo copia ni lo reinstala. Deja el proyecto listo para programar. No crea escenas ni scripts del juego.

1. Corré el script desde la carpeta del juego:

```
powershell -ExecutionPolicy Bypass -File tools\start.ps1
```

2. Si esta carpeta es el plugin (`tools/install.ps1`), pará. `/start` se corre en el juego.
3. Si falta una pieza del plugin (`.cursor/docs/RULES.md`, `.cursor/docs/ARCHITECTURE.md`, agentes o skills), pará y decilo. No la traigas de otro lado. La copia la hace `install.cmd` desde la carpeta del plugin.
4. Si falta `project.godot`, o no es un proyecto de Godot, pará y decilo. No lo crees. Lo crea Godot. `install.cmd` recibe la carpeta donde buscar los juegos y no la adivina.
5. El script crea, solo si faltan, la base: `assets/audio`, `resources/enemies`, `resources/items`, `scenes/enemies`, `scenes/player`, `scenes/ui`, `scripts/autoload`, `scripts/config`, `scripts/data`, `scripts/game`, `scripts/enemies`, `scripts/player`, `scripts/shared`, `scripts/ui`, `scripts/audio`, `tests`, `docs/design`. También `README.md`, `docs/design/DECISIONS.md`, `docs/design/LOG.md`, `.gitignore` y `tests/run_tests.ps1`.
6. Si ese archivo o esa carpeta ya estaba, no se toca. Una carpeta que el juego sumó (`levels`, `quests`, `world`) se queda.
7. Decí qué creó y qué ya estaba. Si cierra en `Listo para programar`, el repo quedó preparado.
8. El paso que sigue lo marca el líder: un nodo 2D vacío como escena principal, F5, ventana vacía.
