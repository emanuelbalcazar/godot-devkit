---
name: test
description: >-
  Corre las pruebas headless del juego y dice cuáles pasan. Se usa con /test.
  No arregla el juego.
disable-model-invocation: true
---

# Probar

Corré las pruebas. No cambies scripts para que pasen.

1. Godot es `GODOT_BIN`, si no `GODOT`, si no el ejecutable de consola que haya en la máquina.
2. Si existe `tests/run_tests.ps1`, corré ese archivo.
3. Si no, y existe `tools/smoke_test.ps1`, corré ese.
4. Si no hay runner, corré cada `tests/test_*.gd` con `--headless --path <raíz> --script res://tests/<archivo>.gd`.
5. Pasa solo si imprime `RESULT OK` y no hay `SCRIPT ERROR`, `Parse Error` ni una línea `FAIL`.
6. Decí cada prueba y si pasó. Si falla, citá la línea. El arreglo lo escribe la persona.
