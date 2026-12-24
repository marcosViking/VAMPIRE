extends Node3D

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")

var _player: CharacterBody3D
var _status_label: Label


func _ready() -> void:
	_build_world()
	_spawn_player()
	_build_hud()


func _process(_delta: float) -> void:
	if not is_instance_valid(_player) or not is_instance_valid(_status_label):
		return

	var mode: StringName = _player.get("camera_mode")
	var player_class: StringName = _player.get("character_class")
	var mode_label := "Isométrica / aérea" if mode == &"isometric" else "Primeira pessoa"
	var class_label := _class_display_name(player_class)
	_status_label.text = (
		"VAMPIRE — DARK WORLD  |  PROTÓTIPO TÉCNICO GODOT 4.8\n"
		+ "Perspectiva: %s  |  Classe: %s  |  Personagem lógico: único" % [mode_label, class_label]
	)


func _build_world() -> void:
	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.035, 0.043, 0.067, 1.0)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.31, 0.34, 0.43, 1.0)
	environment.ambient_light_energy = 0.7
	world_environment.environment = environment
	add_child(world_environment)

	var key_light := DirectionalLight3D.new()
	key_light.name = "Moonlight"
	key_light.rotation_degrees = Vector3(-48.0, -32.0, 0.0)
	key_light.light_color = Color(0.68, 0.74, 0.9, 1.0)
	key_light.light_energy = 1.15
	key_light.shadow_enabled = true
	add_child(key_light)

	_add_floor()
	_add_box_obstacle("RuinedTowerWest", Vector3(-9.0, 0.0, -5.0), Vector3(3.0, 6.0, 3.0), Color(0.13, 0.15, 0.2, 1.0))
	_add_box_obstacle("RuinedTowerEast", Vector3(9.0, 0.0, -7.0), Vector3(3.5, 8.0, 3.5), Color(0.16, 0.15, 0.19, 1.0))
	_add_box_obstacle("StoneWallNorth", Vector3(0.0, 0.0, -15.0), Vector3(22.0, 3.0, 1.0), Color(0.12, 0.14, 0.18, 1.0))
	_add_box_obstacle("StonePillarSouthWest", Vector3(-10.0, 0.0, 9.0), Vector3(1.6, 4.0, 1.6), Color(0.2, 0.16, 0.17, 1.0))
	_add_box_obstacle("StonePillarSouthEast", Vector3(10.0, 0.0, 9.0), Vector3(1.6, 4.0, 1.6), Color(0.2, 0.16, 0.17, 1.0))


func _add_floor() -> void:
	var floor_body := StaticBody3D.new()
	floor_body.name = "Ground"
	add_child(floor_body)

	var floor_size := Vector3(48.0, 1.0, 48.0)
	var floor_shape := BoxShape3D.new()
	floor_shape.size = floor_size
	var floor_collision := CollisionShape3D.new()
	floor_collision.position.y = -0.5
	floor_collision.shape = floor_shape
	floor_body.add_child(floor_collision)

	var floor_mesh := BoxMesh.new()
	floor_mesh.size = floor_size
	var floor_material := StandardMaterial3D.new()
	floor_material.albedo_color = Color(0.075, 0.085, 0.11, 1.0)
	floor_material.roughness = 0.92

	var floor_instance := MeshInstance3D.new()
	floor_instance.position.y = -0.5
	floor_instance.mesh = floor_mesh
	floor_instance.material_override = floor_material
	floor_body.add_child(floor_instance)


func _add_box_obstacle(
	obstacle_name: String,
	world_position: Vector3,
	box_size: Vector3,
	color: Color
) -> void:
	var obstacle := StaticBody3D.new()
	obstacle.name = obstacle_name
	obstacle.position = world_position
	add_child(obstacle)

	var shape := BoxShape3D.new()
	shape.size = box_size
	var collision := CollisionShape3D.new()
	collision.position.y = box_size.y * 0.5
	collision.shape = shape
	obstacle.add_child(collision)

	var mesh := BoxMesh.new()
	mesh.size = box_size
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.86

	var mesh_instance := MeshInstance3D.new()
	mesh_instance.position.y = box_size.y * 0.5
	mesh_instance.mesh = mesh
	mesh_instance.material_override = material
	obstacle.add_child(mesh_instance)


func _spawn_player() -> void:
	_player = PLAYER_SCENE.instantiate() as CharacterBody3D
	if _player == null:
		push_error("Não foi possível instanciar o personagem do protótipo.")
		return

	_player.name = "Player"
	_player.position = Vector3(0.0, 0.05, 4.0)
	add_child(_player)


func _build_hud() -> void:
	var canvas := CanvasLayer.new()
	canvas.layer = 10
	add_child(canvas)

	_status_label = Label.new()
	_status_label.position = Vector2(24.0, 20.0)
	_status_label.custom_minimum_size = Vector2(920.0, 56.0)
	_status_label.add_theme_font_size_override("font_size", 18)
	_status_label.add_theme_color_override("font_color", Color(0.94, 0.94, 0.98, 1.0))
	canvas.add_child(_status_label)

	var help_label := Label.new()
	help_label.position = Vector2(24.0, 82.0)
	help_label.custom_minimum_size = Vector2(980.0, 48.0)
	help_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	help_label.add_theme_font_size_override("font_size", 14)
	help_label.add_theme_color_override("font_color", Color(0.76, 0.79, 0.87, 1.0))
	help_label.text = (
		"WASD: mover  |  ESPAÇO: pular  |  V: alternar câmera  |  "
		+ "1: Humano  2: Vampiro  3: Lobisomem  |  "
		+ "Mouse: olhar na primeira pessoa  |  ESC: liberar cursor"
	)
	canvas.add_child(help_label)


func _class_display_name(player_class: StringName) -> String:
	match player_class:
		&"human":
			return "Humano"
		&"vampire":
			return "Vampiro"
		&"werewolf":
			return "Lobisomem"
		_:
			return "Desconhecida"
