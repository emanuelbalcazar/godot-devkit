---
name: sheets
description: >-
  Revisa que cada res:// exista, que una escena cite un script que está, y
  que .tscn y .tres vayan en UTF-8 sin BOM. Se usa con /sheets. No reescribe
  el juego.
disable-model-invocation: true
---

# Fichas

Revisá el catálogo sin jugar. No edites scripts ni escenas.

1. Buscá `res://` en `*.tscn`, `*.tres` y `*.gd`.
2. Cada ruta tiene que existir en el proyecto. Una que no existe se lista con el archivo que la cita.
3. Una escena cita un script que no está: también se lista.
4. Un `.tscn` o `.tres` en UTF-8 con BOM se lista. Esos archivos van sin BOM.
5. Cada fallo en su renglón, con una línea en blanco entre uno y otro. No uses lista de markdown. Si no hay nada, una línea: sano. No corras pruebas: eso es `/test`, y solo si lo piden.
