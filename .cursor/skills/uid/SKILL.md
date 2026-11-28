---
name: uid
description: >-
  Lista scripts, escenas y recursos de Godot a los que les falta el .uid, o
  .uid que quedaron solos. Se usa con /uid. No inventa identificadores.
disable-model-invocation: true
---

# Uid

Godot escribe un `.uid` al lado de cada `.gd`, `.tscn` y `.tres`. Se versiona con su archivo.

1. Recorré el proyecto, sin `.godot/` ni `build/`.
2. Listá cada `.gd`, `.tscn` o `.tres` que no tenga su `.uid` al lado.
3. Listá cada `.uid` cuyo archivo ya no está.
4. No escribas un `.uid` a mano. Si faltan, el paso es abrir el proyecto o correr `Godot --headless --path <raíz> --import --quit`, y volver a mirar.
