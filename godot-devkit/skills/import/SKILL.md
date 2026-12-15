---
name: import
description: >-
  Importa el proyecto en Godot headless para que una clase nueva exista antes
  de las pruebas. Se usa con /import. No toca scripts.
disable-model-invocation: true
---

# Importar

Una clase nueva no existe para `--script` hasta que Godot importa el proyecto.

1. Godot es `GODOT_BIN`, si no `GODOT`, si no el ejecutable de consola.
2. Corré `Godot --headless --path <raíz> --import --quit`.
3. Decí si terminó sin `SCRIPT ERROR` ni `Parse Error`.
4. No edites scripts. Si el error es de código, lo ve quien programa.
