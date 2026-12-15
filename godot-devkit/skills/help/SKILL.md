---
name: help
description: >-
  Lee los skills del plugin y lista cada comando con para qué sirve. Se usa
  con /help. No ejecuta los otros comandos.
disable-model-invocation: true
---

# Ayuda

Listá los comandos que el plugin tiene ahora. La lista sale de los archivos, no de una tabla copiada.

1. La raíz del plugin es la carpeta que contiene `skills/` y `.cursor-plugin/plugin.json`.
2. Leé el frente de cada `skills/*/SKILL.md`: `name` y `description`.
3. Respondé con una tabla, ordenada por nombre. La primera columna es el comando (`/name`). La segunda es la descripción, en una o dos líneas.
4. Si un skill no tiene `description`, usá el primer título del archivo.
5. No inventes un comando que no tenga carpeta. No ejecutes los otros skills. No edites archivos.
