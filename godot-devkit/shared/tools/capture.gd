## Saca una captura de la escena principal.
## Sale en docs/captures/. Hace falta ventana: con --headless la imagen sale vacía.
## Uso: Godot --path . -s res://tools/capture.gd
extends SceneTree


func _initialize() -> void:
	_shot.call_deferred()


func _shot() -> void:
	var scene_path := str(ProjectSettings.get_setting("application/run/main_scene", ""))
	if scene_path == "":
		print("FAIL no hay escena principal")
		quit(1)
		return
	var packed: PackedScene = load(scene_path)
	if packed == null:
		print("FAIL no carga ", scene_path)
		quit(1)
		return
	var width := int(ProjectSettings.get_setting("display/window/size/viewport_width", 1280))
	var height := int(ProjectSettings.get_setting("display/window/size/viewport_height", 720))
	var view := SubViewport.new()
	view.size = Vector2i(maxi(width, 1), maxi(height, 1))
	view.disable_3d = true
	view.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(view)
	var stage: Node = packed.instantiate()
	view.add_child(stage)
	for _i in 3:
		await RenderingServer.frame_post_draw
	var path := ProjectSettings.globalize_path("res://docs/captures/capture.png")
	DirAccess.make_dir_recursive_absolute(path.get_base_dir())
	var image := view.get_texture().get_image()
	if image == null:
		print("FAIL sin imagen")
		quit(1)
		return
	var error: int = image.save_png(path)
	if error != OK:
		print("FAIL ", error)
		quit(1)
		return
	print("RESULT OK")
	print(path)
	quit(0)
