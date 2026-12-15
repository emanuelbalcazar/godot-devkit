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
