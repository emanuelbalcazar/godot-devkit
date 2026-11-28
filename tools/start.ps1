# Prepara la base de carpetas de un proyecto que Godot ya creó.
# No crea project.godot. No copia el plugin. No pisa un archivo que ya está.
# Uso: powershell -ExecutionPolicy Bypass -File tools\start.ps1
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$templates = Join-Path $PSScriptRoot "templates"

function Write-Utf8File([string]$path, [string]$text) {
	$utf8 = New-Object System.Text.UTF8Encoding $false
	[System.IO.File]::WriteAllText($path, $text, $utf8)
}

function Add-IfMissing([string]$relative, [string]$template, [hashtable]$replacements, [string]$source = "") {
	$destination = Join-Path $root $relative
	if (Test-Path -LiteralPath $destination) {
		Write-Host "Ya estaba $relative"
		return
	}
	$folder = Split-Path -Parent $destination
	if ($folder -and -not (Test-Path -LiteralPath $folder)) {
		New-Item -ItemType Directory -Force -Path $folder | Out-Null
	}
	if (-not $source) {
		$source = $templates
	}
	$text = [System.IO.File]::ReadAllText((Join-Path $source $template))
	if ($replacements) {
		foreach ($key in $replacements.Keys) {
			$text = $text.Replace($key, [string]$replacements[$key])
		}
	}
	Write-Utf8File $destination $text
	Write-Host "Creado $relative"
}

if (Test-Path -LiteralPath (Join-Path $root "tools\install.ps1")) {
	Write-Host "Esta carpeta es el plugin. /start se corre en el juego."
	exit 1
}

$markers = @(
	".cursor\docs\RULES.md",
	".cursor\docs\ARCHITECTURE.md",
	".cursor\agents\leader.md",
	".cursor\rules\leader.mdc",
	".cursor\skills\start\SKILL.md",
	".cursor\skills\commit\SKILL.md",
	".cursor\skills\test\SKILL.md"
)
foreach ($marker in $markers) {
	if (-not (Test-Path -LiteralPath (Join-Path $root $marker))) {
		Write-Host "Falta el plugin: $marker"
		Write-Host "start no lo copia."
		exit 1
	}
}
Write-Host "El plugin ya está."

$project = Join-Path $root "project.godot"
if (-not (Test-Path -LiteralPath $project)) {
	Write-Host "Falta project.godot. Se crea desde Godot, no desde el plugin."
	exit 1
}
$project_text = [System.IO.File]::ReadAllText($project)
if ($project_text -notmatch "config_version") {
	Write-Host "project.godot no es un proyecto de Godot."
	exit 1
}
Write-Host "Proyecto Godot."

$name = Split-Path -Leaf $root
$match = [regex]::Match($project_text, 'config/name="([^"]+)"')
if ($match.Success) {
	$name = $match.Groups[1].Value
}

$folders = @(
	"assets\audio",
	"resources\enemies",
	"resources\items",
	"scenes\enemies",
	"scenes\player",
	"scenes\ui",
	"scripts\autoload",
	"scripts\config",
	"scripts\data",
	"scripts\game",
	"scripts\enemies",
	"scripts\player",
	"scripts\shared",
	"scripts\ui",
	"scripts\audio",
	"tests",
	"docs",
	"docs\design"
)
foreach ($folder in $folders) {
	$path = Join-Path $root $folder
	if (-not (Test-Path -LiteralPath $path)) {
		New-Item -ItemType Directory -Force -Path $path | Out-Null
		Write-Host "Creada $folder\"
	}
}

Add-IfMissing "README.md" "README.md" @{ "{{NOMBRE}}" = $name }
$sheets = Join-Path $root ".cursor\docs"
Add-IfMissing "docs\design\DECISIONS.md" "TEMPLATE.md" $null $sheets
Add-IfMissing "docs\design\LOG.md" "TEMPLATE-LOG.md" $null $sheets
Add-IfMissing ".gitignore" "gitignore.txt" $null
Add-IfMissing "tests\run_tests.ps1" "run_tests.ps1" $null

foreach ($folder in $folders) {
	$path = Join-Path $root $folder
	$entries = @(Get-ChildItem -LiteralPath $path -Force -ErrorAction SilentlyContinue)
	if ($entries.Count -eq 0) {
		New-Item -ItemType File -Path (Join-Path $path ".gitkeep") | Out-Null
		Write-Host "Creado $folder\.gitkeep"
	}
}

Write-Host "Listo para programar."
exit 0
