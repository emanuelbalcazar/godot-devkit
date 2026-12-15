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
2. Si falta `tests/run_tests.ps1`, copiá `shared/tests/run_tests.ps1` del plugin, tal cual. No escribas otro runner.
3. Corré `tests/run_tests.ps1`. Si el juego ya tenía `tools/smoke_test.ps1` y no hay `tests/test_*.gd`, corré ese.
4. Pasa solo si imprime `RESULT OK` y no hay `SCRIPT ERROR`, `Parse Error` ni una línea `FAIL`.
5. Decí cada prueba y si pasó. Si falla, citá la línea. El arreglo lo escribe la persona.
