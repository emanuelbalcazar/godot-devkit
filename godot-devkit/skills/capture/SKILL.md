---
name: capture
description: >-
  Saca una captura de la escena principal con ventana y la guarda en
  docs/captures/. Si falta tools/capture.gd, lo copia del plugin. Se usa con
  /capture.
disable-model-invocation: true
---

# Captura

Una captura con `--headless` sale vacía. Hace falta ventana.

1. Si falta `tools/capture.gd`, copiá `shared/tools/capture.gd` del plugin, tal cual. No escribas otro script. Si el juego ya tiene el suyo, usá ese.
2. Corré `Godot --path . -s res://tools/capture.gd` sin `--headless`. Hace falta escena principal en el proyecto.
3. La imagen queda en `docs/captures/`. Decí la ruta y qué salió.
4. No mires solo el archivo: si hay pantalla, mirala. Nada cortado, nada pegado.
