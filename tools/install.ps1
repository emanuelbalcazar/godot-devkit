# Copia este plugin a cada carpeta con project.godot dentro de la ruta indicada.
# Ese archivo lo crea Godot. El instalador lo busca y no lo crea.
# Pisa agentes, reglas, skills, .cursor/docs y tools/start.ps1.
# No escribe en docs/ del juego.
# No toca decisiones, bitácora, escenas ni scripts del juego.
# Uso: install.cmd "C:\ruta\de\los\juegos"
param(
	[Parameter(Position = 0)]
	[string]$Raiz = ""
)

$ErrorActionPreference = "Stop"

$plugin = Split-Path -Parent $PSScriptRoot

$trees = @(
	".cursor\agents",
	".cursor\rules",
	".cursor\skills",
	".cursor\docs",
	"tools\templates"
)
$files = @(
	"tools\start.ps1"
)
$manifest_name = ".cursor\plugin-manifest.txt"

function To-Full([string]$path) {
	return [System.IO.Path]::GetFullPath($path).TrimEnd("\", "/")
}

function To-Rel([string]$base, [string]$full) {
	$rel = $full.Substring($base.Length).TrimStart("\", "/")
	return ($rel -replace "\\", "/")
}

function Get-PluginFiles() {
	$list = New-Object System.Collections.Generic.List[string]
	foreach ($rel in $files) {
		$full = Join-Path $plugin $rel
		if (-not (Test-Path -LiteralPath $full)) {
			throw "Falta en el plugin: $rel"
		}
		$list.Add(($rel -replace "\\", "/"))
	}
	foreach ($tree in $trees) {
		$full = Join-Path $plugin $tree
		if (-not (Test-Path -LiteralPath $full)) {
			throw "Falta en el plugin: $tree"
		}
		Get-ChildItem -LiteralPath $full -Recurse -File | ForEach-Object {
			$rel = To-Rel $plugin $_.FullName
			if ($rel -like ".cursor/rules/game/*") {
				return
			}
			$list.Add($rel)
		}
	}
	return $list
}

function Find-GodotProjects([string]$root) {
	$found = New-Object System.Collections.Generic.List[string]
	$stack = New-Object System.Collections.Generic.Stack[string]
	$stack.Push($root)
	$skip = @(".git", ".godot", ".import", "node_modules")
	while ($stack.Count -gt 0) {
		$dir = $stack.Pop()
		$project = Join-Path $dir "project.godot"
		if (Test-Path -LiteralPath $project) {
			$text = [System.IO.File]::ReadAllText($project)
			if ($text -match "config_version") {
				$found.Add((To-Full $dir))
			}
		}
		Get-ChildItem -LiteralPath $dir -Directory -Force -ErrorAction SilentlyContinue | ForEach-Object {
			if ($skip -contains $_.Name) {
				return
			}
			$stack.Push($_.FullName)
		}
	}
	return $found
}

function Read-Manifest([string]$path) {
	$set = New-Object "System.Collections.Generic.HashSet[string]" ([StringComparer]::OrdinalIgnoreCase)
	if (-not (Test-Path -LiteralPath $path)) {
		return $set
	}
	foreach ($line in [System.IO.File]::ReadAllLines($path)) {
		$item = $line.Trim()
		if ($item) {
			[void]$set.Add(($item -replace "\\", "/"))
		}
	}
	return $set
}

function Remove-EmptyParents([string]$file, [string]$stop) {
	$dir = Split-Path -Parent $file
	while ($dir.Length -gt $stop.Length -and $dir.StartsWith($stop, [StringComparison]::OrdinalIgnoreCase)) {
		$left = @(Get-ChildItem -LiteralPath $dir -Force -ErrorAction SilentlyContinue)
		if ($left.Count -gt 0) {
			break
		}
		Remove-Item -LiteralPath $dir
		$dir = Split-Path -Parent $dir
	}
}

function Plugin-IgnoreBlock([string[]]$rels) {
	$lines = New-Object System.Collections.Generic.List[string]
	$lines.Add("# plugin: lo copia install.cmd")
	$lines.Add(".cursor/")
	foreach ($rel in ($rels | Sort-Object)) {
		if ($rel -like ".cursor/agents/*" -or $rel -like ".cursor/skills/*" -or $rel -like ".cursor/docs/*" -or $rel -like ".cursor/rules/*") {
			continue
		}
		$lines.Add($rel)
	}
	$lines.Add("# fin plugin")
	return ($lines -join "`n")
}

function Set-Gitignore([string]$game, [string[]]$rels) {
	$path = Join-Path $game ".gitignore"
	$block = Plugin-IgnoreBlock $rels
	$utf8 = New-Object System.Text.UTF8Encoding $false
	if (-not (Test-Path -LiteralPath $path)) {
		$template = [System.IO.File]::ReadAllText((Join-Path $plugin "tools\templates\gitignore.txt")).TrimEnd("`r", "`n")
		[System.IO.File]::WriteAllText($path, ($template + "`n`n" + $block + "`n"), $utf8)
		return $true
	}
	$text = [System.IO.File]::ReadAllText($path)
	$pattern = "(?s)# plugin: lo copia install\.cmd\r?\n.*?# fin plugin"
	if ($text -match $pattern) {
		$next = [regex]::Replace($text, $pattern, { param($m) $block })
	} else {
		if (-not $text.EndsWith("`n")) {
			$text += "`n"
		}
		$next = $text + "`n" + $block + "`n"
	}
	if ($next -eq $text) {
		return $false
	}
	[System.IO.File]::WriteAllText($path, $next, $utf8)
	return $true
}

function Same-File([string]$from, [string]$to) {
	if (-not (Test-Path -LiteralPath $to)) {
		return $false
	}
	$left = (Get-FileHash -LiteralPath $from -Algorithm SHA256).Hash
	$right = (Get-FileHash -LiteralPath $to -Algorithm SHA256).Hash
	return $left -eq $right
}

if (-not $Raiz) {
	Write-Host "Falta la carpeta donde buscar los juegos."
	Write-Host "Uso: install.cmd `"C:\ruta\de\los\juegos`""
	exit 1
}
if (-not (Test-Path -LiteralPath $Raiz)) {
	Write-Host "No existe la carpeta: $Raiz"
	exit 1
}

$raiz_full = To-Full $Raiz
$plugin_full = To-Full $plugin
Write-Host "Busco juegos en $raiz_full"

$plugin_files = Get-PluginFiles
$current = New-Object "System.Collections.Generic.HashSet[string]" ([StringComparer]::OrdinalIgnoreCase)
foreach ($rel in $plugin_files) {
	[void]$current.Add($rel)
}

$games = @(Find-GodotProjects $raiz_full | Where-Object { $_ -ne $plugin_full })
if ($games.Count -eq 0) {
	Write-Host "No hay proyectos Godot en $raiz_full"
	exit 1
}

$installed = 0
$updated = 0
$ready = 0

foreach ($game in ($games | Sort-Object)) {
	Write-Host $game
	$manifest_path = Join-Path $game $manifest_name
	$had_manifest = Test-Path -LiteralPath $manifest_path
	$previous = Read-Manifest $manifest_path
	$copied = 0
	$removed = 0

	foreach ($rel in $plugin_files) {
		$from = Join-Path $plugin ($rel -replace "/", "\")
		$to = Join-Path $game ($rel -replace "/", "\")
		if (Same-File $from $to) {
			continue
		}
		$folder = Split-Path -Parent $to
		if ($folder -and -not (Test-Path -LiteralPath $folder)) {
			New-Item -ItemType Directory -Force -Path $folder | Out-Null
		}
		Copy-Item -LiteralPath $from -Destination $to -Force
		$copied++
	}

	foreach ($rel in $previous) {
		if ($current.Contains($rel)) {
			continue
		}
		$to = Join-Path $game ($rel -replace "/", "\")
		if (Test-Path -LiteralPath $to) {
			Remove-Item -LiteralPath $to -Force
			Remove-EmptyParents $to $game
			$removed++
		}
	}

	$game_rules = Join-Path $game ".cursor\rules\game"
	if (-not (Test-Path -LiteralPath $game_rules)) {
		New-Item -ItemType Directory -Force -Path $game_rules | Out-Null
	}

	$ignore_changed = Set-Gitignore $game @($plugin_files)

	if ($copied -eq 0 -and $removed -eq 0 -and $had_manifest -and -not $ignore_changed) {
		Write-Host "  ya esta actualizado"
		$ready++
		continue
	}

	$utf8 = New-Object System.Text.UTF8Encoding $false
	$manifest_dir = Split-Path -Parent $manifest_path
	if (-not (Test-Path -LiteralPath $manifest_dir)) {
		New-Item -ItemType Directory -Force -Path $manifest_dir | Out-Null
	}
	$lines = @($plugin_files | Sort-Object)
	[System.IO.File]::WriteAllText($manifest_path, (($lines -join "`n") + "`n"), $utf8)

	if (-not $had_manifest) {
		Write-Host "  instalado"
		$installed++
	} else {
		Write-Host "  actualizado"
		$updated++
	}
}

Write-Host "Listo. $($games.Count) juego(s): $installed instalado(s), $updated actualizado(s), $ready al dia."
exit 0
