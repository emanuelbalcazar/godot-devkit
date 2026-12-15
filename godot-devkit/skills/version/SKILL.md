---
name: version
description: >-
  Imprime la versión del plugin y el resumen de cambios de esa versión, leídos
  de CHANGELOG.md. Se usa con /version. No edita el changelog ni la versión
  del juego.
disable-model-invocation: true
---

# Versión

Decí qué versión del kit está en el plugin y qué trajo. Esta es la versión del kit, no el build del juego (`scripts/config/version.gd`).

1. La raíz del plugin es la carpeta que contiene este skill y `.cursor-plugin/plugin.json`.
2. Leé `version` en `.cursor-plugin/plugin.json`.
3. Leé `CHANGELOG.md` en esa misma raíz. La sección de esa versión es el resumen. Copiá sus viñetas, cortas, sin agregar cambios que la hoja no dice.
4. No edites `CHANGELOG.md` ni `plugin.json`.

El mensaje usa este formato y nada más. El título y el número salen del plugin. Cada viñeta del changelog es un renglón propio, con una línea en blanco entre una y otra. No uses lista de markdown (`-`, `*` ni `1.`): el chat las junta en un solo párrafo.

```
🎮 **Godot Devkit**
🏷️ `1.1.0`

▸ Primer cambio, en su propio renglón.

▸ Segundo cambio, separado del anterior por una línea en blanco.
```
