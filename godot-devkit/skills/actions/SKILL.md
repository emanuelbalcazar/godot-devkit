---
name: actions
description: >-
  Compara el mapa de entrada de project.godot con las acciones que leen los
  scripts. Se usa con /actions. No edita el mapa ni el código.
disable-model-invocation: true
---

# Acciones

El mapa de entrada vive en `project.godot`. Un script que pide una acción que no está no falla: la tecla no hace nada.

1. Leé las acciones de la sección `[input]` de `project.godot`.
2. En `*.gd`, buscá `is_action_pressed`, `is_action_just_pressed`, `is_action_just_released`, `is_action`, `get_axis` y `event.is_action`.
3. Listá cada acción que un script pide y el mapa no define, con el archivo y la línea.
4. Listá cada acción del mapa que ningún script lee.
5. No edites `project.godot` ni los scripts. Cada acción que no coincide en su renglón, con una línea en blanco entre una y otra. No uses lista de markdown. Si no hay nada, una línea: sano.
