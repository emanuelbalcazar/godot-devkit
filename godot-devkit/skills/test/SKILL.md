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
4. Pasa solo si imprime `RESULT OK` y no hay `SCRIPT ERROR`, `Parse Error` ni una línea `FAIL`. Si el fallo es una clase que no existe, corré una vez `Godot --headless --path <raíz> --import --quit` y volvé a correr el runner.
5. Cada prueba en su renglón, con una línea en blanco entre una y otra. No uses lista de markdown. Si falla, la línea del error va en el renglón siguiente. El arreglo lo escribe la persona.
