extends CharacterBody3D
class_name VampirePlayerController

signal camera_mode_changed(mode: StringName)
signal character_class_changed(character_class: StringName)

const MODE_ISOMETRIC: StringName = &"isometric"
const MODE_FIRST_PERSON: StringName = &"first_person"
const CLASS_HUMAN: StringName = &"human"
const CLASS_VAMPIRE: StringName = &"vampire"
const CLASS_WEREWOLF: StringName = &"werewolf"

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
var _look_pitch: float = 0.0


func _ready() -> void:
	_register_default_inputs()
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


func _physics_process(delta: float) -> void:
	var input_vector := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_back"
	)
	var move_direction := _get_move_direction(input_vector)
	var acceleration := ground_acceleration if is_on_floor() else air_acceleration
	var target_horizontal := move_direction * movement_speed

	velocity.x = move_toward(velocity.x, target_horizontal.x, acceleration * delta)
	velocity.z = move_toward(velocity.z, target_horizontal.z, acceleration * delta)

	if not is_on_floor():
		velocity.y -= gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity

	move_and_slide()
	# O pivô isométrico acompanha a posição, mas não herda o yaw do corpo.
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


func set_character_class(selected_class: StringName) -> void:
	if (
		selected_class != CLASS_HUMAN
		and selected_class != CLASS_VAMPIRE
		and selected_class != CLASS_WEREWOLF
	):
		push_warning("Classe visual desconhecida: %s" % String(selected_class))
		return

	if character_class == selected_class:
		visual_root.call("set_archetype", selected_class)
		return

	character_class = selected_class
	visual_root.call("set_archetype", character_class)
	character_class_changed.emit(character_class)


func _apply_camera_mode() -> void:
	var use_first_person := camera_mode == MODE_FIRST_PERSON
	isometric_camera.current = not use_first_person
	first_person_camera.current = use_first_person

	# A malha de corpo inteiro é ocultada apenas na apresentação em primeira pessoa.
	# O CharacterBody3D, sua colisão e seu estado permanecem únicos.
	visual_root.visible = not use_first_person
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


func _register_key_action(action_name: StringName, key_code: int) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)

	for existing_event in InputMap.action_get_events(action_name):
		if existing_event is InputEventKey and existing_event.physical_keycode == key_code:
			return

	var key_event := InputEventKey.new()
	key_event.physical_keycode = key_code
	InputMap.action_add_event(action_name, key_event)
