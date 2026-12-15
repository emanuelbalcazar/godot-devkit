---
name: devlog
description: >-
  Sube la compilación en scripts/config/version.gd, actualiza las novedades
  del póster y genera la imagen del devlog. Si faltan los scripts, los copia
  del plugin. Se usa con /devlog. No commitea.
disable-model-invocation: true
---

# Devlog

Sube el número en el único lugar y genera el póster. No corre `git commit` ni `git add`.

## Si falta la herramienta

Si falta `scripts/config/version.gd`, `scripts/shared/version.gd` o `tools/devlog.gd`, copiá el archivo del plugin, tal cual, desde `shared/` con la misma ruta. No escribas un generador nuevo. Si el archivo ya está, no lo reemplaces: solo se editan `SEMVER`, `BUILD` y `ENTRIES`.

## Versión

1. Leé `SEMVER` y `BUILD` en `scripts/config/version.gd`.
2. Sumá 1 a `BUILD`.
3. Si la persona escribió un semver (`0.2.0`), cambialo. Si no, `SEMVER` queda.
4. No escribas el número en `project.godot` ni en `tools/devlog.gd`. El generador copia el semver al proyecto.

## Novedades

Reescribí `ENTRIES` en `tools/devlog.gd` con lo que se ve al jugar en esta versión.

- Cada bloque es `["new"` o `"change"`, título, líneas `[nombre, explicación]`.
- Frases cortas, en español, para quien no lee el código.
- `new` es algo que antes no estaba. `change` corrige algo que ya se veía.
- No anotes reglas, commits, archivos ni refactors.
- Conservá del póster anterior lo que sigue siendo noticia de este semver. Sumá lo nuevo. Si el semver cambió, el póster es solo de esa versión.
- Si no hay nada nuevo que se vea, dejá las entradas y decilo. Igual subí el build y generá.

## Imagen

Corré Godot con ventana. `--headless` deja el texto vacío.

```
Godot --path . -s res://tools/devlog.gd
```

Usá la consola de Godot 4 del proyecto. La imagen sale en `docs/devlog/` y no se sube a git.

Mirá el póster. Nada cortado, nada pegado. En el chat, dos renglones con una línea en blanco entre ellos: `v… · build …` y la ruta del archivo. No uses lista de markdown.
