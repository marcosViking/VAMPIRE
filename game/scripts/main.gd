extends Node3D

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")
const MISSION_TARGET: int = 3
const CAMPAIGN_DIRECTOR_SCRIPT = preload("res://scripts/campaign_director.gd")
const CAMPAIGN_WORLD_SCRIPT = preload("res://scripts/campaign_world.gd")
const VISUALS = preload("res://scripts/gothic_visuals.gd")

var _campaign: Node
var _campaign_world: Node3D
var _player: CharacterBody3D
var _status_label: Label
var _objective_label: Label
var _feedback_label: Label
var _resource_title: Label
var _health_bar: ProgressBar
var _resource_bar: ProgressBar
var _experience_bar: ProgressBar
var _character_sheet: PanelContainer
var _sheet_label: Label
var _name_input: LineEdit
var _enemies_defeated: int = 0
var _enemies_required: int = MISSION_TARGET
var _campaign_complete: bool = false
var mission_completed: bool = false


func _ready() -> void:
	if OS.has_feature("dedicated_server") or "--server" in OS.get_cmdline_user_args():
		call_deferred("_open_dedicated_server_scene")
		return
	_campaign = CAMPAIGN_DIRECTOR_SCRIPT.new()
	_campaign.name = "CampaignDirector"
	add_child(_campaign)
	mission_completed = bool(_campaign.call("is_current_mission_complete"))
	_campaign_complete = bool(_campaign.get("campaign_complete"))
	_build_world()
	_spawn_player()
	_spawn_enemies()
	_build_hud()


func _open_dedicated_server_scene() -> void:
	var error := get_tree().change_scene_to_file("res://scenes/dedicated_server.tscn")
	if error != OK:
		push_error("Não foi possível abrir a cena do servidor dedicado: %s" % error_string(error))


func _process(_delta: float) -> void:
	if not is_instance_valid(_player):
		return
	_update_hud()


func _build_world() -> void:
	var world_environment := WorldEnvironment.new()
	world_environment.name = "GothicNightEnvironment"
	world_environment.environment = VISUALS.night_environment()
	add_child(world_environment)

	var moonlight := DirectionalLight3D.new()
	moonlight.name = "ColdMoonlight"
	moonlight.rotation_degrees = Vector3(-42.0, -28.0, 0.0)
	moonlight.light_color = Color("#aebbd9")
	moonlight.light_energy = 0.82
	moonlight.shadow_enabled = true
	moonlight.directional_shadow_max_distance = 72.0
	add_child(moonlight)

	var moon := MeshInstance3D.new()
	moon.name = "BloodMoon"
	var moon_mesh := SphereMesh.new()
	moon_mesh.radius = 4.0
	moon_mesh.height = 8.0
	moon.mesh = moon_mesh
	moon.position = Vector3(-27.0, 31.0, -63.0)
	var moon_material := StandardMaterial3D.new()
	moon_material.albedo_color = Color("#5a263d")
	moon_material.emission_enabled = true
	moon_material.emission = Color("#8c354c")
	moon_material.emission_energy_multiplier = 0.72
	moon_material.roughness = 1.0
	moon.material_override = moon_material
	add_child(moon)

	var rim_light := DirectionalLight3D.new()
	rim_light.name = "DistantRimLight"
	rim_light.rotation_degrees = Vector3(-18.0, 145.0, 0.0)
	rim_light.light_color = Color("#8b5269")
	rim_light.light_energy = 0.22
	add_child(rim_light)

	_build_campaign_region()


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
		push_error("Não foi possível instanciar o personagem.")
		return

	_player.name = "Player"
	_player.position = Vector3(0.0, 0.05, 4.0)
	add_child(_player)
	_player.connect("status_message", Callable(self, "_show_message"))
	_player.connect("character_sheet_requested", Callable(self, "_toggle_character_sheet"))


func _build_campaign_region() -> void:
	if not is_instance_valid(_campaign):
		return
	_campaign_world = CAMPAIGN_WORLD_SCRIPT.new() as Node3D
	_campaign_world.name = "CampaignWorld"
	add_child(_campaign_world)
	var region: Dictionary = _campaign.call("current_region")
	var mission: Dictionary = _campaign.call("current_mission")
	_campaign_world.call("build_region", region, mission)


func _spawn_enemies() -> void:
	if _campaign_complete or mission_completed:
		return
	var mission: Dictionary = _campaign.call("current_mission")
	_enemies_required = maxi(1, int(mission.get("enemy_count", MISSION_TARGET)))
	var health_multiplier := float(mission.get("enemy_health_multiplier", 1.0))
	var damage_multiplier := float(mission.get("enemy_damage_multiplier", 1.0))
	var xp_reward := int(mission.get("enemy_xp_reward", 25))
	var is_boss := bool(mission.get("is_boss", false))
	var enemy_title := String(mission.get("enemy_title", "Sentinela Corrompida"))
	var enemy_tint := Color(String(mission.get("enemy_tint", "#a52f48")))
	var enemy_scale := float(mission.get("enemy_scale", 1.0))

	for index in range(_enemies_required):
		var angle := TAU * float(index) / float(_enemies_required)
		var radius := 8.0 if is_boss else 6.5 + float(index % 2) * 2.0
		var spawn_position := Vector3(cos(angle) * radius, 0.05, sin(angle) * radius - 4.0)
		var enemy := ENEMY_SCENE.instantiate() as CharacterBody3D
		enemy.name = "%s_%02d" % [enemy_title.replace(" ", "_"), index + 1]
		enemy.set("max_health", 90.0 * health_multiplier)
		enemy.set("attack_damage", 9.0 * damage_multiplier)
		enemy.set("experience_reward", xp_reward)
		enemy.set("visual_tint", enemy_tint)
		enemy.scale = Vector3.ONE * enemy_scale
		enemy.position = spawn_position
		add_child(enemy)
		enemy.connect("died", Callable(self, "_on_enemy_died"))


func _build_hud() -> void:
	var canvas := CanvasLayer.new()
	canvas.layer = 10
	add_child(canvas)

	var top_panel := PanelContainer.new()
	top_panel.position = Vector2(20.0, 18.0)
	top_panel.custom_minimum_size = Vector2(500.0, 166.0)
	_apply_gothic_panel(top_panel, Color("#9b7549"))
	canvas.add_child(top_panel)

	var top_box := VBoxContainer.new()
	top_box.add_theme_constant_override("separation", 4)
	top_panel.add_child(top_box)

	_status_label = _make_label("VAMPIRE — DARK WORLD | VISUAL ALPHA 0.3.0", 19, Color(0.96, 0.93, 0.9, 1.0))
	top_box.add_child(_status_label)

	var level_label := _make_label("Nível, classe e perspectiva aparecem aqui.", 14, Color(0.78, 0.81, 0.88, 1.0))
	level_label.name = "ProfileSummary"
	top_box.add_child(level_label)

	top_box.add_child(_make_label("VIDA", 12, Color(0.91, 0.54, 0.55, 1.0)))
	_health_bar = _make_progress_bar(455.0)
	_apply_gothic_bar(_health_bar, Color("#7c263e"))
	top_box.add_child(_health_bar)

	_resource_title = _make_label("RECURSO", 12, Color(0.64, 0.73, 0.92, 1.0))
	top_box.add_child(_resource_title)
	_resource_bar = _make_progress_bar(455.0)
	_apply_gothic_bar(_resource_bar, Color("#a06d49"))
	top_box.add_child(_resource_bar)

	_experience_bar = _make_progress_bar(455.0)
	_apply_gothic_bar(_experience_bar, Color("#b08a48"))
	_experience_bar.max_value = 100.0
	top_box.add_child(_experience_bar)

	_objective_label = _make_label("Missão: elimine as três Sentinelas Corrompidas.", 16, Color(0.92, 0.82, 0.64, 1.0))
	_objective_label.position = Vector2(24.0, 206.0)
	_objective_label.custom_minimum_size = Vector2(620.0, 32.0)
	canvas.add_child(_objective_label)

	_feedback_label = _make_label("WASD mover | Espaço pular | F atacar | Q habilidade | V câmera | ENTER próxima missão", 14, Color(0.84, 0.86, 0.91, 1.0))
	_feedback_label.position = Vector2(24.0, 674.0)
	_feedback_label.custom_minimum_size = Vector2(1200.0, 28.0)
	canvas.add_child(_feedback_label)

	_character_sheet = PanelContainer.new()
	_character_sheet.name = "CharacterSheet"
	_character_sheet.position = Vector2(930.0, 18.0)
	_character_sheet.custom_minimum_size = Vector2(350.0, 378.0)
	_apply_gothic_panel(_character_sheet, Color("#6f3947"))
	_character_sheet.visible = false
	canvas.add_child(_character_sheet)

	var sheet_box := VBoxContainer.new()
	sheet_box.add_theme_constant_override("separation", 8)
	_character_sheet.add_child(sheet_box)
	sheet_box.add_child(_make_label("FICHA DO PERSONAGEM", 17, Color(0.95, 0.88, 0.78, 1.0)))
	_name_input = LineEdit.new()
	_name_input.placeholder_text = "Nome do personagem (2 a 24 caracteres)"
	_name_input.max_length = 24
	_name_input.text = String(_player.get("character_name"))
	_name_input.text_submitted.connect(_apply_character_name)
	sheet_box.add_child(_name_input)
	var apply_name_button := Button.new()
	apply_name_button.text = "Aplicar nome"
	apply_name_button.pressed.connect(func() -> void: _apply_character_name(_name_input.text))
	_apply_gothic_button(apply_name_button)
	sheet_box.add_child(apply_name_button)
	_sheet_label = _make_label("", 14, Color(0.84, 0.86, 0.91, 1.0))
	_sheet_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_sheet_label.custom_minimum_size = Vector2(295.0, 220.0)
	sheet_box.add_child(_sheet_label)

	var save_button := Button.new()
	save_button.text = "Salvar personagem (F5)"
	save_button.pressed.connect(_save_character)
	_apply_gothic_button(save_button)
	sheet_box.add_child(save_button)
	var load_button := Button.new()
	load_button.text = "Carregar personagem (F9)"
	load_button.pressed.connect(_load_character)
	_apply_gothic_button(load_button)
	sheet_box.add_child(load_button)

	_update_hud()


func _apply_gothic_panel(panel: Control, accent: Color) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.025, 0.024, 0.035, 0.94)
	style.border_color = accent
	style.set_border_width_all(1)
	style.set_corner_radius_all(4)
	style.content_margin_left = 14.0
	style.content_margin_right = 14.0
	style.content_margin_top = 10.0
	style.content_margin_bottom = 10.0
	style.shadow_color = Color(0.0, 0.0, 0.0, 0.42)
	style.shadow_size = 7
	panel.add_theme_stylebox_override("panel", style)


func _apply_gothic_bar(bar: ProgressBar, fill_color: Color) -> void:
	var background := StyleBoxFlat.new()
	background.bg_color = Color("#15151b")
	background.border_color = Color("#51434a")
	background.set_border_width_all(1)
	background.set_corner_radius_all(2)
	var fill := StyleBoxFlat.new()
	fill.bg_color = fill_color
	fill.set_corner_radius_all(2)
	bar.add_theme_stylebox_override("background", background)
	bar.add_theme_stylebox_override("fill", fill)


func _apply_gothic_button(button: Button) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#221e27")
	normal.border_color = Color("#80603f")
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(3)
	normal.content_margin_left = 10.0
	normal.content_margin_right = 10.0
	var hover := StyleBoxFlat.new()
	hover.bg_color = Color("#3a2634")
	hover.border_color = Color("#bd8b54")
	hover.set_border_width_all(1)
	hover.set_corner_radius_all(3)
	var pressed := StyleBoxFlat.new()
	pressed.bg_color = Color("#4a2434")
	pressed.border_color = Color("#d1a06c")
	pressed.set_border_width_all(1)
	pressed.set_corner_radius_all(3)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_color_override("font_color", Color("#e1d4c0"))
	button.add_theme_color_override("font_hover_color", Color("#fff0d9"))


func _make_label(label_text: String, font_size: int, font_color: Color) -> Label:
	var label := Label.new()
	label.text = label_text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", font_color)
	return label


func _make_progress_bar(width: float) -> ProgressBar:
	var bar := ProgressBar.new()
	bar.custom_minimum_size = Vector2(width, 17.0)
	bar.min_value = 0.0
	bar.max_value = 100.0
	bar.value = 100.0
	bar.show_percentage = false
	return bar


func _update_hud() -> void:
	if not is_instance_valid(_player):
		return

	var sheet: Dictionary = _player.call("get_character_sheet")
	var player_class: StringName = _player.get("character_class")
	var mode: StringName = _player.get("camera_mode")
	var mode_label := "Isométrica / aérea" if mode == &"isometric" else "Primeira pessoa"
	var health_value: float = float(sheet.health)
	var max_health_value: float = float(sheet.max_health)
	var resource_value: float = float(sheet.resource)
	var max_resource_value: float = float(sheet.max_resource)
	var class_name_value: String = String(sheet.get("class_name", "Desconhecida"))

	var mission: Dictionary = _campaign.call("current_mission")
	var region: Dictionary = _campaign.call("current_region")
	_status_label.text = "VAMPIRE — %s | %s | %s | Nível %d" % [
		String(region.get("name", "Região")),
		String(sheet.character_name),
		class_name_value,
		int(sheet.level)
	]
	_health_bar.max_value = max_health_value
	_health_bar.value = health_value
	_resource_bar.max_value = max_resource_value
	_resource_bar.value = resource_value
	_resource_title.text = "%s  |  %s" % [String(sheet.resource_name).to_upper(), String(sheet.ability_name)]
	_experience_bar.value = float(sheet.experience)

	var remaining := maxi(0, _enemies_required - _enemies_defeated)
	var chapter_number := int(mission.get("chapter_index", 0)) + 1
	var chapter_mission := int(mission.get("chapter_mission", 1))
	var chapter_title := String(mission.get("chapter_title", "Campanha"))
	var mission_title := String(mission.get("title", "Missão"))
	if _campaign_complete:
		_objective_label.text = "CAMPANHA CONCLUÍDA — O Coração de Cinza foi derrotado."
	elif mission_completed:
		_objective_label.text = "MISSÃO CONCLUÍDA — CAPÍTULO %d/5 • %s | %s — pressione ENTER." % [
			chapter_number, chapter_title, mission_title
		]
	else:
		_objective_label.text = "CAPÍTULO %d/5 • %s | MISSÃO %d/3: %s | Inimigos restantes: %d" % [
			chapter_number, chapter_title, chapter_mission, mission_title, remaining
		]

	if _character_sheet.visible:
		_sheet_label.text = (
			"Nome: %s\nClasse: %s\nNível: %d\nXP: %d/100\n\n"
			+ "FOR %d    AGI %d\nEND %d    INT %d\n\n"
			+ "Vida: %.0f / %.0f\n%s: %.0f / %.0f\n"
			+ "Dano corpo a corpo: %.0f\nHabilidade: %s"
		) % [
			String(sheet.character_name), class_name_value, int(sheet.level), int(sheet.experience),
			int(sheet.strength), int(sheet.agility), int(sheet.endurance), int(sheet.intelligence),
			health_value, max_health_value, String(sheet.resource_name),
			resource_value, max_resource_value, float(sheet.melee_damage), String(sheet.ability_name)
		]

	if not bool(_player.get("is_alive")):
		_feedback_label.text = "DERROTADO — pressione F9 para carregar o último salvamento."


func _on_enemy_died(_enemy: Node3D) -> void:
	if mission_completed or _campaign_complete:
		return
	_enemies_defeated = mini(_enemies_required, _enemies_defeated + 1)
	if _enemies_defeated >= _enemies_required:
		var mission: Dictionary = _campaign.call("current_mission")
		if bool(_campaign.call("mark_current_mission_complete")):
			mission_completed = true
			var completion_xp := int(mission.get("completion_xp", 50))
			_player.call("gain_experience", completion_xp)
			_show_message("Missão concluída! Recompensa: %d XP. Pressione ENTER." % completion_xp)
	_update_hud()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER:
			if mission_completed:
				_advance_campaign()


func _advance_campaign() -> void:
	if not mission_completed or _campaign_complete:
		return
	if not bool(_campaign.call("advance_to_next_mission")):
		_campaign_complete = bool(_campaign.get("campaign_complete"))
		if _campaign_complete:
			_show_message("Campanha concluída. O Véu foi fechado.")
			_update_hud()
		return

	for enemy in get_tree().get_nodes_in_group("enemies"):
		if is_instance_valid(enemy):
			var parent := enemy.get_parent()
			if parent != null:
				parent.remove_child(enemy)
				enemy.queue_free()

	if is_instance_valid(_campaign_world):
		remove_child(_campaign_world)
		_campaign_world.queue_free()
	_campaign_world = null

	mission_completed = false
	_enemies_defeated = 0
	_player.global_position = Vector3(0.0, 0.05, 9.0)
	_player.velocity = Vector3.ZERO
	_build_campaign_region()
	_spawn_enemies()
	var mission: Dictionary = _campaign.call("current_mission")
	_show_message(String(mission.get("briefing", "A próxima missão começou.")))
	_update_hud()


func _toggle_character_sheet() -> void:
	if not is_instance_valid(_character_sheet):
		return
	_character_sheet.visible = not _character_sheet.visible
	_update_hud()


func _show_message(message: String) -> void:
	if is_instance_valid(_feedback_label):
		_feedback_label.text = message


func _apply_character_name(value: String) -> void:
	if is_instance_valid(_player) and bool(_player.call("set_character_name", value)):
		if is_instance_valid(_name_input):
			_name_input.text = String(_player.get("character_name"))
		_show_message("Nome do personagem atualizado.")
	else:
		_show_message("Use um nome entre 2 e 24 caracteres, sem controles.")


func _save_character() -> void:
	if is_instance_valid(_player) and bool(_player.call("save_character")):
		_show_message("Personagem salvo em user://saves/character.cfg.")
	else:
		_show_message("Falha ao salvar personagem.")


func _load_character() -> void:
	if is_instance_valid(_player) and bool(_player.call("load_character")):
		if is_instance_valid(_name_input):
			_name_input.text = String(_player.get("character_name"))
		_show_message("Personagem carregado.")
	else:
		_show_message("Save não encontrado ou inválido.")
