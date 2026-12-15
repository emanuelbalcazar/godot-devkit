---
name: format
description: >-
  Revisa los scripts GDScript: errores y avisos de Godot, constantes en
  CONSTANT_CASE, tipos, y el formato. Se usa con /format. Formatea solo si
  gdformat está instalado.
disable-model-invocation: true
---

# Formato

Godot marca el error de parseo y, si el proyecto lo tiene activo, el aviso del editor (variable sin usar, sin tipo, sombreada, división entera, código inalcanzable, acceso inseguro). Una constante en minúscula no la marca: eso es la guía de estilo.

1. Godot es `GODOT_BIN`, si no `GODOT`, si no el ejecutable de consola.
2. Corré `Godot --headless --path <raíz> --import --quit`. No uses `--debug`: si hay un error de parseo, el depurador se queda esperando una tecla.
3. Anotá cada `SCRIPT ERROR`, `Parse Error` y cada `WARNING` de un `.gd`, con archivo y línea. El texto del aviso se copia tal cual. No lo conviertas en un arreglo.
4. En cada `.gd`, fuera de `.godot/`, listá también:
   - una `const` o un miembro de `enum` que no esté en `CONSTANT_CASE` (`const SPEED`, no `const speed`)
   - un `class_name` que no esté en PascalCase
   - una función, una variable o una señal que no esté en snake_case
   - una variable, un parámetro o un retorno sin tipo
   - un `:=` sin el tipo escrito
5. Si `gdlint` está en el PATH, corré `gdlint` sobre los `.gd` y sumá su salida. Si no está, el paso 4 alcanza.
6. El informe es esa lista. No renombres una constante ni le pongas el tipo: lo escribe quien programa, y actualiza quien la usa.
7. El formato lo hace `gdformat`, si está en el PATH: corré `gdformat` sobre los `.gd` del proyecto, sin `.godot/`. Si no está, no reescribas los scripts a mano. Decí que falta `gdformat` (`pip install "gdtoolkit==4.*"`) y dejá el informe del chequeo.
8. Cada aviso en su renglón, con archivo y línea, y una línea en blanco entre uno y otro. No uses lista de markdown. El texto del aviso se copia tal cual. Si no hay nada, una línea: sano.
