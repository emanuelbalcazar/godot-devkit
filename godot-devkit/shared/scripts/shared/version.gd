## Arma el texto de versión y copia el semver a project.godot.
extends RefCounted

const Numbers = preload("res://scripts/config/version.gd")


static func semver() -> String:
	return Numbers.SEMVER.strip_edges()


static func build_number() -> int:
	return maxi(0, Numbers.BUILD)


static func label() -> String:
	return "v%s · build %d" % [semver(), build_number()]


static func devlog_line() -> String:
	return "Devlog · %s" % label()


static func image_name() -> String:
	return "devlog_v%s.png" % semver()


## Escribe config/version en project.godot si no coincide. No reescribe el resto del archivo.
static func apply_project() -> void:
	var path := ProjectSettings.globalize_path("res://project.godot")
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return
	var text := file.get_as_text()
	file.close()
	var wanted := 'config/version="%s"' % semver()
	var pattern := RegEx.new()
	pattern.compile("(?m)^config/version=.*$")
	var next := text
	if pattern.search(text):
		next = pattern.sub(text, wanted, true)
	else:
		next = text.replace("[application]\n", "[application]\n%s\n" % wanted)
	if next == text:
		return
	var out := FileAccess.open(path, FileAccess.WRITE)
	if out == null:
		return
	out.store_string(next)
	out.close()
