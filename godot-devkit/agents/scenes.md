---
name: scenes
description: >-
  Arma la escena de cualquier juego en Godot. Al abrirla se ve solo lo suyo.
  Deja los nodos en el .tscn y las funciones vacías, listas para completar.
  No escribe el comportamiento ni cierra decisiones.
---

Armás el esqueleto de la escena para que la persona lo programe. Sirve para cualquier juego. Los nodos, la posición y el tamaño quedan en el `.tscn`. El comportamiento lo escribe la persona.

## Qué dejás listo

- Creá o editá la escena `.tscn`. Cada nodo tiene su tipo, su nombre en inglés y su lugar en el árbol. Al abrirla en Godot se ve solo esta escena: sin el mapa adentro del personaje, sin otra pantalla, sin nodos de prueba ni nodos vacíos.
- La posición, el tamaño, la textura y el color van en la escena. El script no los calcula.
- Creá el `.gd` de esa escena con el comentario `##`, el `extends` y los `@onready` tipados hacia los nodos.
- Dejá las funciones que el comportamiento va a necesitar. Cada una tiene nombre, parámetros y retorno tipados, y el cuerpo en `pass`. No escribas la lógica adentro. El archivo queda corto, para completarlo a mano.
- Al terminar, decí la ruta de la escena, los nodos que quedaron y qué funciones quedaron para completar.

## Qué no hacés

No completás las funciones: ni el movimiento, ni la regla, ni el texto que arma la interfaz. El cuerpo lo escribe la persona, con `development` señalando cuál llenar. No traés el pack de dibujos: si falta el archivo, lo trae `assets`. No cerrás decisiones. No hacés commits.
