extends SceneTree

const MAIN_SCENE: PackedScene = preload("res://scenes/main.tscn")


func _initialize() -> void:
	call_deferred("_capture")


func _capture() -> void:
	var main := MAIN_SCENE.instantiate() as Node3D
	if main == null:
		_fail("Não foi possível instanciar a cena principal.")
		return
	root.add_child(main)

	# Let the real gameplay scene create its world, player, enemies and HUD.
	for _frame in range(8):
		await process_frame

	if main.get_node_or_null("Player") == null:
		_fail("A cena principal não criou o personagem.")
		return
	if main.get_node_or_null("CampaignWorld/CathedralNave") == null:
		_fail("A cidade gótica não foi construída na cena principal.")
		return

	# Evidence framing: one rendered gameplay frame containing the player and city.
	var camera := Camera3D.new()
	camera.name = "EvidenceCamera"
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = 48.0
	main.add_child(camera)
	camera.global_position = Vector3(0.0, 34.0, 39.0)
	camera.look_at(Vector3(0.0, 4.0, -8.0), Vector3.UP)
	camera.make_current()

	for _frame in range(3):
		await process_frame
	await RenderingServer.frame_post_draw

	var viewport := root as Viewport
	var image := viewport.get_texture().get_image()
	if image.is_empty() or image.get_width() < 640 or image.get_height() < 360:
		_fail("O framebuffer não retornou uma imagem válida.")
		return

	var output_path := OS.get_environment("VAMPIRE_SCREENSHOT_OUTPUT")
	if output_path.is_empty():
		output_path = ProjectSettings.globalize_path("user://vampire-visual-evidence.png")
	var directory_error := DirAccess.make_dir_recursive_absolute(output_path.get_base_dir())
	if directory_error != OK:
		_fail("Não foi possível criar o diretório da captura: %s" % error_string(directory_error))
		return

	var save_error := image.save_png(output_path)
	if save_error != OK:
		_fail("Falha ao salvar a captura PNG: %s" % error_string(save_error))
		return

	var metadata := FileAccess.open(output_path + ".txt", FileAccess.WRITE)
	if metadata == null:
		_fail("A imagem foi salva, mas o manifesto de evidência não pôde ser criado.")
		return
	metadata.store_line("Project: VAMPIRE — DARK WORLD")
	metadata.store_line("Scene: res://scenes/main.tscn")
	metadata.store_line("Engine: %s" % Engine.get_version_info().string)
	metadata.store_line("PR head commit: %s" % OS.get_environment("VAMPIRE_SOURCE_COMMIT"))
	metadata.store_line("Checked-out runtime revision: %s" % OS.get_environment("GITHUB_SHA"))
	metadata.store_line("Capture: Godot runtime framebuffer; non-headless OpenGL under Xvfb/Mesa")
	metadata.store_line("Contents: procedural gothic city, player, enemies, lighting and in-game HUD")
	metadata.close()

	print("SCREENSHOT_CAPTURED: %s" % output_path)
	quit(0)


func _fail(message: String) -> void:
	push_error(message)
	quit(1)
