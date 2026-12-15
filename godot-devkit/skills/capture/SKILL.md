---
name: capture
description: >-
  Saca capturas del juego con ventana, si el proyecto ya tiene un script de
  captura. Se usa con /capture. No crea ese script.
disable-model-invocation: true
---

# Captura

Una captura con `--headless` sale vacía. Hace falta ventana.

1. Si el juego tiene un script de captura, corrélo con Godot sin `--headless`, como indica ese archivo.
2. Las imágenes quedan donde ese script las escribe. Decí la carpeta y qué salió.
3. Si el juego no tiene script de captura, decilo y parás. No lo escribas. La persona coloca la escena y el script.
4. No mires solo el archivo: si hay pantalla, mirala. Nada cortado, nada pegado.
