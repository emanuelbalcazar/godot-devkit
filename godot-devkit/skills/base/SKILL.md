---
name: base
description: >-
  Prepara la base de carpetas, la documentación y el runner de pruebas de un
  proyecto que Godot ya creó. No crea project.godot y no pisa lo que ya está.
  Se usa con /base.
disable-model-invocation: true
---

# Base

Deja el proyecto listo para programar. No crea escenas ni scripts del juego. No copia el plugin: las reglas, los skills y los agentes ya están en Cursor.

1. Si en esta carpeta está `.cursor-plugin/plugin.json`, pará. `/base` se corre en el juego.
2. Si falta `project.godot`, o el archivo no tiene `config_version`, pará y decilo. No lo crees. Lo crea Godot.
3. El nombre del juego sale de `config/name="..."` en `project.godot`. Si no está, es el nombre de la carpeta.
4. Creá estas carpetas solo si faltan: `assets/audio`, `resources/enemies`, `resources/items`, `scenes/enemies`, `scenes/player`, `scenes/ui`, `scripts/autoload`, `scripts/config`, `scripts/data`, `scripts/game`, `scripts/enemies`, `scripts/player`, `scripts/shared`, `scripts/ui`, `scripts/audio`, `tests`, `docs/design`, `.cursor/rules/game`.
5. Si el archivo ya estaba, no se toca. Una carpeta que el juego sumó (`levels`, `quests`, `world`) se queda. Escribí en UTF-8 sin BOM.

`README.md`, con `{{NOMBRE}}` reemplazado:

```markdown
# {{NOMBRE}}

Juego en Godot 4.

Qué es y qué quedó cerrado está en `docs/design/DECISIONS.md`. El paso en curso está en `docs/design/LOG.md`.

Las carpetas de trabajo son `assets`, `resources`, `scenes`, `scripts` y `tests`. Las pruebas se corren con `tests/run_tests.ps1`.
```

`docs/design/DECISIONS.md`:

```markdown
# Decisiones

Esto es el juego: qué es, qué se siente y qué queda cerrado. No dice en qué archivo vive cada cosa. El código se escribe aparte y esta hoja es lo que no se pierde.

Cuando una cifra de acá cambie, se cambia acá primero.

## Qué es

El nombre del juego. El género, la cámara y la escala del pixel.

## Loop

Qué hace quien juega en una vuelta completa, desde que entra hasta que guarda.

## Qué quedó cerrado

Reglas que ya no se rediscuten en cada paso.

## Qué quedó escrito y no cerrado

Ideas que todavía no se juegan.
```

`docs/design/LOG.md`:

```markdown
# Bitácora

Esto es solo de este juego. Otro juego tiene la suya. Acá se registra una característica del juego ya terminada: qué se hizo y qué se vio al probarlo. Un avance chico o intermedio queda en el commit. Qué es el juego vive en `docs/design/DECISIONS.md`.

## Paso en curso

Todavía no hay uno. El primero es un nodo 2D vacío como escena principal. F5 abre una ventana vacía, sin error.

## Hecho

Nada todavía.
```

`.gitignore`:

```gitignore
.godot/
.import/
export.cfg
export_presets.cfg

.DS_Store
Thumbs.db
```

`tests/run_tests.ps1`:

```powershell
# Corre cada tests/test_*.gd sin ventana.
# Godot se toma de -Godot, de GODOT_BIN, de GODOT, o del PATH.
param(
	[string]$Godot = ""
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

if (-not $Godot) { $Godot = $env:GODOT_BIN }
if (-not $Godot) { $Godot = $env:GODOT }
if (-not $Godot) {
	$cmd = Get-Command godot, godot_console -ErrorAction SilentlyContinue | Select-Object -First 1
	if ($cmd) { $Godot = $cmd.Source }
}
if (-not $Godot) {
	Write-Host "No encuentro Godot. Definí GODOT_BIN o GODOT."
	exit 2
}

$tests = @(Get-ChildItem -LiteralPath (Join-Path $root "tests") -Filter "test_*.gd" -File -ErrorAction SilentlyContinue)
if ($tests.Count -eq 0) {
	Write-Host "No hay tests/test_*.gd"
	exit 0
}

$fallo = $false
foreach ($test in $tests) {
	Write-Host "PRUEBA $($test.Name)"
	$salida = & $Godot --headless --path $root --script "res://tests/$($test.Name)" 2>&1 | Out-String
	Write-Host $salida
	if ($salida -match "SCRIPT ERROR|Parse Error|(?m)^FAIL" -or $salida -notmatch "RESULT OK") {
		Write-Host "FALLO $($test.Name)"
		$fallo = $true
	}
}

if ($fallo) { exit 1 }
Write-Host "RESULT OK"
exit 0
```

6. En cada carpeta de la lista que haya quedado vacía, creá `.gitkeep`. Si ya tiene algo, no.
7. Decí qué creó y qué ya estaba.
8. El paso que sigue lo marca el líder: un nodo 2D vacío como escena principal, F5, ventana vacía.
