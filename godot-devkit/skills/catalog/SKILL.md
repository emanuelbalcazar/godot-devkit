---
name: catalog
description: >-
  Recorre las fichas y lista un lanzamiento, un efecto, un paso de misión, una
  estadística o una escena que nombran y no existe. Se usa con /catalog. No
  edita fichas.
disable-model-invocation: true
---

# Catálogo

Una ficha carga igual aunque nombre algo que no está. El fallo aparece cuando ese contenido entra en juego.

1. Recorré los `.tres` del proyecto, sin `.godot/`.
2. Cada nombre que una ficha cita tiene que existir: un lanzamiento, un efecto, un paso de misión, una estadística o la escena de un enemigo. Existe si hay otra ficha, una entrada del registro o el archivo.
3. Listá el nombre que no existe y la ficha que lo cita.
4. Una ruta `res://` que no apunta a un archivo la cubre `/sheets`. Acá el fallo es un nombre.
5. No edites fichas ni scripts. Cada nombre roto en su renglón, con la ficha, y una línea en blanco entre uno y otro. No uses lista de markdown. Si no hay nada, una línea: sano.
