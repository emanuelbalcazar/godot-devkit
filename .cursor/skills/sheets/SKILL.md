---
name: sheets
description: >-
  Revisa que las escenas y los scripts del juego carguen y que cada res://
  apunte a un archivo que existe. Se usa con /sheets. No reescribe el juego.
disable-model-invocation: true
---

# Fichas

Revisá el catálogo sin jugar. No edites scripts ni escenas.

1. Buscá `res://` en `*.tscn`, `*.tres` y `*.gd`.
2. Cada ruta tiene que existir en el proyecto. Una que no existe se lista con el archivo que la cita.
3. Una escena cita un script que no está: también se lista.
4. El informe es la lista de lo que no cierra. Vacía si está sano. No corras pruebas: eso es `/test`, y solo si lo piden.
