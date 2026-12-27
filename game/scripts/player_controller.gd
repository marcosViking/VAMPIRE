extends CharacterBody3D
class_name VampirePlayerController

signal camera_mode_changed(mode: StringName)
signal character_class_changed(character_class: StringName)
signal health_changed(current: float, maximum: float)
signal resource_changed(current: float, maximum: float, label: String)
signal experience_changed(current: int, level: int)
signal character_sheet_requested
signal status_message(message: String)
signal died

const MODE_ISOMETRIC: StringName = &"isometric"
const MODE_FIRST_PERSON: StringName = &"first_person"
const CLASS_HUMAN: StringName = &"human"
const CLASS_VAMPIRE: StringName = &"vampire"
const CLASS_WEREWOLF: StringName = &"werewolf"
const DEFAULT_SAVE_PATH: String = "user://saves/character.cfg"
const PROFILE_SCRIPT = preload("res://scripts/character_profile.gd")
const SAVE_SYSTEM = preload("res://scripts/save_system.gd")

@export var movement_speed: float = 5.0
@export var ground_acceleration: float = 22.0
@export var air_acceleration: float = 7.0
@export var jump_velocity: float = 4.5
@export var gravity: float = 20.0
@export_range(0.0005, 0.01, 0.0001) var mouse_sensitivity: float = 0.0022

@onready var visual_root: Node3D = $VisualRoot
@onready var isometric_pivot: Node3D = $IsometricPivot
@onready var isometric_camera: Camera3D = $IsometricPivot/IsometricCamera
@onready var first_person_pivot: Node3D = $FirstPersonPivot
@onready var first_person_camera: Camera3D = $FirstPersonPivot/FirstPersonCamera

var camera_mode: StringName = MODE_ISOMETRIC
var character_class: StringName = CLASS_HUMAN
var character_name: String = "Sobrevivente"
var max_health: float = 115.0
var health: float = 115.0
var max_resource: float = 80.0
var resource: float = 80.0
var resource_name: String = "Foco"
var ability_name: String = "Disparo Tático"
var level: int = 1
var experience: int = 0
var is_alive: bool = true
var is_feral_form: bool = false
var strength: int = 8
var agility: int = 7
var endurance: int = 8
var intelligence: int = 6

var _profile: Dictionary = {}
var _look_pitch: float = 0.0
var _attack_cooldown_left: float = 0.0
var _ability_cooldown_left: float = 0.0
var _feral_time_left: float = 0.0


func _ready() -> void:
	add_to_group("player")
	_register_default_inputs()
	_apply_profile(PROFILE_SCRIPT.defaults_for(character_class), true)
	visual_root.call("set_archetype", character_class)
	isometric_pivot.global_position = global_position + Vector3(0.0, 1.45, 0.0)
	_apply_camera_mode()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_V:
				var next_mode := MODE_FIRST_PERSON if camera_mode == MODE_ISOMETRIC else MODE_ISOMETRIC
				set_camera_mode(next_mode)
			KEY_1:
				set_character_class(CLASS_HUMAN)
			KEY_2:
				set_character_class(CLASS_VAMPIRE)
			KEY_3:
				set_character_class(CLASS_WEREWOLF)
			KEY_C:
				character_sheet_requested.emit()
			KEY_F5:
				status_message.emit("Personagem salvo." if save_character() else "Não foi possível salvar.")
			KEY_F9:
				status_message.emit("Personagem carregado." if load_character() else "Nenhum save válido encontrado.")
			KEY_ESCAPE:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	elif event is InputEventMouseMotion:
		if camera_mode == MODE_FIRST_PERSON and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			rotation.y -= event.relative.x * mouse_sensitivity
			_look_pitch = clampf(
				_look_pitch - event.relative.y * mouse_sensitivity,
				deg_to_rad(-85.0),
				deg_to_rad(85.0)
			)
			first_person_pivot.rotation.x = _look_pitch

	elif event is InputEventMouseButton:
		if (
			camera_mode == MODE_FIRST_PERSON
			and event.pressed
			and event.button_index == MOUSE_BUTTON_LEFT
		):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _process(delta: float) -> void:
	_attack_cooldown_left = maxf(0.0, _attack_cooldown_left - delta)
	_ability_cooldown_left = maxf(0.0, _ability_cooldown_left - delta)

	if is_feral_form:
		_feral_time_left = maxf(0.0, _feral_time_left - delta)
		if _feral_time_left <= 0.0:
			is_feral_form = false
			status_message.emit("A forma feral terminou.")
	visual_root.call("set_feral_state", is_feral_form)

	if is_alive and not is_feral_form:
		var regen: float = float(_profile.get("resource_regen", 0.0))
		resource = minf(max_resource, resource + regen * delta)
		resource_changed.emit(resource, max_resource, resource_name)


func _physics_process(delta: float) -> void:
	if not is_alive:
		velocity = Vector3.ZERO
		visual_root.call("set_animation_speed", 0.0)
		return

	if Input.is_action_just_pressed("attack"):
		attack_nearby()
	if Input.is_action_just_pressed("class_ability"):
		activate_class_ability()

	var input_vector := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_back"
	)
	var move_direction := _get_move_direction(input_vector)
	var acceleration := ground_acceleration if is_on_floor() else air_acceleration
	var effective_speed := movement_speed * (1.2 if is_feral_form else 1.0)
	var target_horizontal := move_direction * effective_speed

	velocity.x = move_toward(velocity.x, target_horizontal.x, acceleration * delta)
	velocity.z = move_toward(velocity.z, target_horizontal.z, acceleration * delta)

	if not is_on_floor():
		velocity.y -= gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity

	move_and_slide()
	visual_root.call("set_animation_speed", Vector2(velocity.x, velocity.z).length())
	# O pivô isométrico acompanha a posição sem herdar o yaw do corpo.
	isometric_pivot.global_position = global_position + Vector3(0.0, 1.45, 0.0)

	if camera_mode == MODE_ISOMETRIC and move_direction.length_squared() > 0.01:
		var target_yaw := atan2(-move_direction.x, -move_direction.z)
		rotation.y = lerp_angle(rotation.y, target_yaw, 12.0 * delta)


func set_camera_mode(mode: StringName) -> void:
	if mode != MODE_ISOMETRIC and mode != MODE_FIRST_PERSON:
		push_warning("Modo de câmera desconhecido: %s" % String(mode))
		return
	if camera_mode == mode:
		return

	camera_mode = mode
	_apply_camera_mode()
	camera_mode_changed.emit(camera_mode)


func set_character_class(selected_class: StringName) -> bool:
	if not PROFILE_SCRIPT.is_valid_class(selected_class):
		push_warning("Classe desconhecida: %s" % String(selected_class))
		return false

	if character_class == selected_class:
		return true

	character_class = selected_class
	_apply_profile(PROFILE_SCRIPT.defaults_for(character_class), false, true)
	visual_root.call("set_archetype", character_class)
	is_feral_form = false
	_feral_time_left = 0.0
	character_class_changed.emit(character_class)
	status_message.emit("Classe alterada: %s." % String(_profile.get("class_name", "Desconhecida")))
	return true


func attack_nearby() -> bool:
	if not is_alive or _attack_cooldown_left > 0.0:
		return false

	var attack_range: float = float(_profile.get("melee_range", 2.0))
	var target := _find_nearest_enemy(attack_range, true)
	if not is_instance_valid(target):
		return false

	var damage: float = _get_melee_damage()
	target.call("take_damage", damage, self)
	_attack_cooldown_left = float(_profile.get("melee_cooldown", 0.6))
	status_message.emit("Ataque acertou: %.0f de dano." % damage)
	return true


func activate_class_ability() -> bool:
	if not is_alive or _ability_cooldown_left > 0.0:
		return false

	var cost: float = float(_profile.get("ability_cost", 0.0))
	if resource < cost:
		status_message.emit("%s insuficiente." % resource_name)
		return false

	match character_class:
		CLASS_HUMAN:
			var human_target := _find_nearest_enemy(float(_profile.ability_range), false)
			if not is_instance_valid(human_target):
				status_message.emit("Nenhum alvo no alcance do Disparo Tático.")
				return false
			resource -= cost
			human_target.call("take_damage", float(_profile.ability_damage), self)
			_ability_cooldown_left = float(_profile.ability_cooldown)
			status_message.emit("Disparo Tático: alvo atingido.")
		CLASS_VAMPIRE:
			var vampire_target := _find_nearest_enemy(float(_profile.ability_range), false)
			if not is_instance_valid(vampire_target):
				status_message.emit("Nenhum alvo ao alcance do Toque Predatório.")
				return false
			resource -= cost
			vampire_target.call("take_damage", float(_profile.ability_damage), self)
			health = minf(max_health, health + float(_profile.ability_healing))
			health_changed.emit(health, max_health)
			_ability_cooldown_left = float(_profile.ability_cooldown)
			status_message.emit("Toque Predatório: sangue recuperado.")
		CLASS_WEREWOLF:
			var targets := _get_enemies_in_radius(float(_profile.ability_range))
			if targets.is_empty():
				status_message.emit("Nenhum inimigo ao alcance da Ruptura Feral.")
				return false
			resource -= cost
			for target in targets:
				target.call("take_damage", float(_profile.ability_damage), self)
			is_feral_form = true
			_feral_time_left = float(_profile.feral_duration)
			_ability_cooldown_left = float(_profile.ability_cooldown)
			status_message.emit("Ruptura Feral: forma feral ativada.")
		_:
			return false

	resource_changed.emit(resource, max_resource, resource_name)
	return true


func take_damage(amount: float) -> bool:
	if not is_alive or not is_finite(amount) or amount <= 0.0:
		return false

	health = maxf(0.0, health - amount)
	health_changed.emit(health, max_health)
	if health <= 0.0:
		is_alive = false
		is_feral_form = false
		velocity = Vector3.ZERO
		died.emit()
		status_message.emit("Você foi derrotado. Carregue um save ou reinicie a missão.")
	return true


func gain_experience(amount: int) -> void:
	if not is_alive or amount <= 0:
		return

	experience += amount
	var leveled_up := false
	while experience >= 100 and level < 99:
		experience -= 100
		level += 1
		leveled_up = true

	# XP never exceeds the persistence schema once the level cap is reached.
	if level >= 99:
		experience = mini(experience, 99)

	if leveled_up:
		_apply_profile(PROFILE_SCRIPT.defaults_for(character_class), false)
		health = minf(max_health, health + 10.0)
		resource = minf(max_resource, resource + 8.0)
		status_message.emit("Nível %d alcançado! Atributos aprimorados." % level)

	experience_changed.emit(experience, level)
	health_changed.emit(health, max_health)
	resource_changed.emit(resource, max_resource, resource_name)


func set_character_name(value: String) -> bool:
	var normalized := value.strip_edges()
	if normalized.length() < 2 or normalized.length() > 24:
		return false
	for index in range(normalized.length()):
		var codepoint := normalized.unicode_at(index)
		if codepoint < 32 or (codepoint >= 127 and codepoint <= 159):
			return false
	character_name = normalized
	status_message.emit("Nome atualizado: %s." % character_name)
	return true


func save_character(file_path: String = DEFAULT_SAVE_PATH) -> bool:
	var payload := {
		"character_class": character_class,
		"display_name": character_name,
		"level": level,
		"experience": experience,
		"health": health,
		"resource": resource,
		"position": global_position
	}
	return SAVE_SYSTEM.save_character(file_path, payload)


func load_character(file_path: String = DEFAULT_SAVE_PATH) -> bool:
	var payload: Dictionary = SAVE_SYSTEM.load_character(file_path)
	if payload.is_empty():
		return false

	var selected_class := StringName(payload.character_class)
	if not PROFILE_SCRIPT.is_valid_class(selected_class):
		return false

	character_class = selected_class
	character_name = String(payload.display_name)
	level = int(payload.level)
	experience = int(payload.experience)
	_apply_profile(PROFILE_SCRIPT.defaults_for(character_class), false)
	health = clampf(float(payload.health), 0.0, max_health)
	resource = clampf(float(payload.resource), 0.0, max_resource)
	global_position = payload.position
	is_alive = health > 0.0
	is_feral_form = false
	_feral_time_left = 0.0
	visual_root.call("set_archetype", character_class)
	health_changed.emit(health, max_health)
	resource_changed.emit(resource, max_resource, resource_name)
	experience_changed.emit(experience, level)
	character_class_changed.emit(character_class)
	return true


func _get_melee_damage() -> float:
	var damage := float(_profile.get("melee_damage", 0.0)) + float(maxi(0, level - 1)) * 2.0
	if is_feral_form:
		damage *= float(_profile.get("feral_damage_multiplier", 1.0))
	return damage


func get_character_sheet() -> Dictionary:
	return {
		"character_name": character_name,
		"class_name": _profile.get("class_name", "Desconhecida"),
		"ability_name": ability_name,
		"resource_name": resource_name,
		"level": level,
		"experience": experience,
		"max_health": max_health,
		"health": health,
		"max_resource": max_resource,
		"resource": resource,
		"strength": strength,
		"agility": agility,
		"endurance": endurance,
		"intelligence": intelligence,
		"melee_damage": _get_melee_damage(),
		"is_feral_form": is_feral_form
	}


func _apply_profile(
	profile: Dictionary,
	refill: bool,
	preserve_ratios: bool = false
) -> void:
	var health_ratio := clampf(health / max_health, 0.0, 1.0) if max_health > 0.0 else 1.0
	var resource_ratio := clampf(resource / max_resource, 0.0, 1.0) if max_resource > 0.0 else 1.0
	_profile = profile.duplicate(true)
	var level_bonus := level - 1
	max_health = float(profile.get("max_health", 100.0)) + level_bonus * 10.0
	max_resource = float(profile.get("max_resource", 80.0)) + level_bonus * 8.0
	resource_name = String(profile.get("resource_name", "Recurso"))
	ability_name = String(profile.get("ability_name", "Habilidade"))
	strength = int(profile.get("strength", 5)) + level_bonus
	agility = int(profile.get("agility", 5)) + level_bonus
	endurance = int(profile.get("endurance", 5)) + level_bonus
	intelligence = int(profile.get("intelligence", 5)) + level_bonus
	if refill:
		health = max_health
		resource = max_resource
	elif preserve_ratios:
		health = max_health * health_ratio
		resource = max_resource * resource_ratio
	else:
		health = clampf(health, 0.0, max_health)
		resource = clampf(resource, 0.0, max_resource)
	health_changed.emit(health, max_health)
	resource_changed.emit(resource, max_resource, resource_name)
	experience_changed.emit(experience, level)


func _find_nearest_enemy(max_distance: float, require_forward: bool) -> Node3D:
	var nearest: Node3D
	var best_distance := max_distance
	var forward := -global_transform.basis.z
	for candidate in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(candidate) or not candidate is Node3D:
			continue
		if bool(candidate.get("is_dead")):
			continue
		var target := candidate as Node3D
		var offset := target.global_position - global_position
		var planar := Vector3(offset.x, 0.0, offset.z)
		var distance := planar.length()
		if distance > best_distance:
			continue
		if require_forward and distance > 0.01 and forward.dot(planar.normalized()) < 0.0:
			continue
		best_distance = distance
		nearest = target
	return nearest


func _get_enemies_in_radius(radius: float) -> Array[Node3D]:
	var targets: Array[Node3D] = []
	for candidate in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(candidate) or not candidate is Node3D:
			continue
		if bool(candidate.get("is_dead")):
			continue
		var target := candidate as Node3D
		var distance := Vector2(
			target.global_position.x - global_position.x,
			target.global_position.z - global_position.z
		).length()
		if distance <= radius:
			targets.append(target)
	return targets


func _apply_camera_mode() -> void:
	var use_first_person := camera_mode == MODE_FIRST_PERSON
	isometric_camera.current = not use_first_person
	first_person_camera.current = use_first_person
	# A malha de corpo inteiro é ocultada apenas na apresentação em primeira pessoa.
	# O CharacterBody3D, a colisão e o estado continuam únicos.
	visual_root.visible = not use_first_person
	visual_root.call("set_first_person_visible", use_first_person)
	Input.mouse_mode = (
		Input.MOUSE_MODE_CAPTURED
		if use_first_person
		else Input.MOUSE_MODE_VISIBLE
	)


func _get_move_direction(input_vector: Vector2) -> Vector3:
	if input_vector.length_squared() < 0.0001:
		return Vector3.ZERO

	var active_camera := (
		isometric_camera
		if camera_mode == MODE_ISOMETRIC
		else first_person_camera
	)
	var camera_basis: Basis = active_camera.global_transform.basis
	var forward := -camera_basis.z
	var right := camera_basis.x
	forward.y = 0.0
	right.y = 0.0
	forward = forward.normalized()
	right = right.normalized()
	var direction := right * input_vector.x + forward * -input_vector.y
	return direction.normalized() if direction.length_squared() > 1.0 else direction


func _register_default_inputs() -> void:
	_register_key_action(&"move_forward", KEY_W)
	_register_key_action(&"move_back", KEY_S)
	_register_key_action(&"move_left", KEY_A)
	_register_key_action(&"move_right", KEY_D)
	_register_key_action(&"jump", KEY_SPACE)
	_register_key_action(&"attack", KEY_F)
	_register_key_action(&"class_ability", KEY_Q)


func _register_key_action(action_name: StringName, key_code: int) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	for existing_event in InputMap.action_get_events(action_name):
		if existing_event is InputEventKey and existing_event.physical_keycode == key_code:
			return
	var key_event := InputEventKey.new()
	key_event.physical_keycode = key_code
	InputMap.action_add_event(action_name, key_event)
