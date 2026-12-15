## Arma la imagen de devlog: título, versión y novedades.
## La versión sale de scripts/config/version.gd. No se escribe acá.
## Cada novedad es [tipo, título, [[nombre, explicación], ...]]. El tipo es "new" o "change".
## Sale en docs/devlog/ a 1080×1350. Hace falta ventana: con --headless el texto sale vacío.
## Uso: Godot --path . -s res://tools/devlog.gd
extends SceneTree

const Version = preload("res://scripts/shared/version.gd")

const WIDTH := 1080
const HEIGHT := 1350
const GOLD := Color(0.85, 0.71, 0.35)
const CREAM := Color(0.95, 0.90, 0.82)
const BACKGROUND := Color(0.09, 0.06, 0.12)
const NEW_COLOR := Color(0.46, 0.76, 0.45)
const CHANGE_COLOR := Color(0.93, 0.62, 0.28)
const CAPTURES := "res://docs/captures"
const BANNER := Vector2i(960, 300)
const FIELD := Color(0.45, 0.76, 0.28)

# Tipo, título del bloque, líneas [nombre, explicación].
const ENTRIES: Array = []


func _initialize() -> void:
	_render.call_deferred()


func _render() -> void:
	Version.apply_project()
	var banner := await _banner()
	var view := SubViewport.new()
	view.size = Vector2i(WIDTH, HEIGHT)
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(view)
	view.add_child(_poster(banner))
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	var relative := "docs/devlog/%s" % Version.image_name()
	var path := ProjectSettings.globalize_path("res://" + relative)
	DirAccess.make_dir_recursive_absolute(path.get_base_dir())
	var error: int = view.get_texture().get_image().save_png(path)
	if error != OK:
		print("FAIL ", error)
		quit(1)
		return
	print("RESULT OK")
	print(path)
	quit(0)


func _poster(banner: Texture2D) -> Control:
	var root_panel := PanelContainer.new()
	root_panel.size = Vector2(WIDTH, HEIGHT)
	root_panel.add_theme_stylebox_override("panel", _fill(BACKGROUND, 0))
	var margin := MarginContainer.new()
	for side in ["left", "right"]:
		margin.add_theme_constant_override("margin_" + side, 44)
	for side in ["top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 36)
	root_panel.add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 14)
	margin.add_child(column)
	var title := str(ProjectSettings.get_setting("application/config/name", "")).to_upper()
	column.add_child(_text(title, 64, GOLD, true))
	column.add_child(_text(Version.devlog_line(), 32, CREAM, true))
	column.add_child(_rule())
	if banner != null:
		column.add_child(_picture(banner))
	for entry in ENTRIES:
		column.add_child(_block(str(entry[0]), str(entry[1]), entry[2]))
	return root_panel


func _banner() -> Texture2D:
	var from_stage := await _main_scene_banner()
	if from_stage != null:
		return from_stage
	return _file_banner()


## La escena principal, quieta, si el proyecto ya tiene una.
func _main_scene_banner() -> Texture2D:
	var scene_path := str(ProjectSettings.get_setting("application/run/main_scene", ""))
	if scene_path == "":
		return null
	var packed: PackedScene = load(scene_path)
	if packed == null:
		return null
	var world := SubViewport.new()
	world.size = BANNER
	world.disable_3d = true
	world.transparent_bg = false
	world.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	world.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	var backdrop := CanvasLayer.new()
	backdrop.layer = -100
	var field := ColorRect.new()
	field.color = FIELD
	field.size = Vector2(BANNER)
	backdrop.add_child(field)
	world.add_child(backdrop)
	var stage: Node = packed.instantiate()
	stage.process_mode = Node.PROCESS_MODE_DISABLED
	world.add_child(stage)
	for camera in stage.find_children("*", "Camera2D", true, false):
		camera.enabled = false
	var shot := Camera2D.new()
	shot.position = _focus(stage)
	shot.zoom = Vector2.ONE
	world.add_child(shot)
	root.add_child(world)
	shot.make_current()
	for _i in 3:
		await RenderingServer.frame_post_draw
	var image := world.get_texture().get_image()
	world.queue_free()
	if image == null or image.is_empty():
		return null
	return ImageTexture.create_from_image(image)


func _focus(stage: Node) -> Vector2:
	var cameras := stage.find_children("*", "Camera2D", true, false)
	if cameras.size() > 0 and cameras[0] is Node2D:
		return (cameras[0] as Node2D).global_position
	var nodes := stage.find_children("*", "Node2D", true, false)
	if nodes.size() > 0 and nodes[0] is Node2D:
		return (nodes[0] as Node2D).global_position
	return Vector2.ZERO


func _file_banner() -> Texture2D:
	var folder := DirAccess.open(CAPTURES)
	if folder == null:
		return null
	var file_name := ""
	for file in folder.get_files():
		if file.ends_with(".png"):
			file_name = file
			break
	if file_name == "":
		return null
	var image := Image.load_from_file(ProjectSettings.globalize_path(CAPTURES.path_join(file_name)))
	if image == null:
		return null
	return ImageTexture.create_from_image(_crop(image))


func _picture(banner: Texture2D) -> PanelContainer:
	var frame := PanelContainer.new()
	var box := _fill(Color(0.05, 0.04, 0.06), 2)
	box.border_color = GOLD
	box.set_border_width_all(4)
	frame.add_theme_stylebox_override("panel", box)
	var texture := TextureRect.new()
	texture.texture = banner
	texture.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	texture.custom_minimum_size = Vector2(BANNER)
	texture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	texture.stretch_mode = TextureRect.STRETCH_SCALE
	frame.add_child(texture)
	return frame


func _crop(image: Image) -> Image:
	var size := Vector2i(960, 300)
	if image.get_width() < size.x or image.get_height() < size.y:
		return image
	var origin := Vector2i((image.get_width() - size.x) / 2, (image.get_height() - size.y) / 2)
	return image.get_region(Rect2i(origin, size))


func _block(kind: String, title: String, lines: Array) -> PanelContainer:
	var frame := PanelContainer.new()
	frame.add_theme_stylebox_override("panel", _fill(Color(0.14, 0.10, 0.08), 8))
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 6)
	frame.add_child(column)
	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 14)
	header.add_child(_badge(kind))
	header.add_child(_text(title, 36, GOLD, false))
	column.add_child(header)
	for line in lines:
		column.add_child(_line(str(line[0]), str(line[1])))
	return frame


func _badge(kind: String) -> PanelContainer:
	var color := NEW_COLOR if kind == "new" else CHANGE_COLOR
	var word := "NUEVO" if kind == "new" else "CAMBIO"
	var badge := PanelContainer.new()
	badge.add_theme_stylebox_override("panel", _fill(color, 4))
	var label := _text(word, 22, Color(0.10, 0.07, 0.05), true)
	label.add_theme_constant_override("outline_size", 0)
	badge.add_child(label)
	return badge


func _line(name: String, detail: String) -> RichTextLabel:
	var line := RichTextLabel.new()
	line.bbcode_enabled = true
	line.fit_content = true
	line.scroll_active = false
	line.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	line.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	line.add_theme_font_size_override("normal_font_size", 26)
	line.add_theme_color_override("default_color", CREAM)
	line.text = "[color=#f2d27a]%s:[/color] %s" % [name, detail]
	return line


func _text(value: String, size: int, color: Color, center: bool) -> Label:
	var label := Label.new()
	label.text = value
	label.horizontal_alignment = (
		HORIZONTAL_ALIGNMENT_CENTER if center else HORIZONTAL_ALIGNMENT_LEFT
	)
	if center:
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color(0.03, 0.02, 0.05))
	label.add_theme_constant_override("outline_size", 4)
	return label


func _rule() -> ColorRect:
	var rule := ColorRect.new()
	rule.color = GOLD
	rule.custom_minimum_size = Vector2(0, 3)
	return rule


func _fill(color: Color, radius: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.set_corner_radius_all(radius)
	box.content_margin_left = 16
	box.content_margin_right = 16
	box.content_margin_top = 10
	box.content_margin_bottom = 10
	return box
