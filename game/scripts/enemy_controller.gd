extends CharacterBody3D
class_name VampireEnemyController

const VISUALS = preload("res://scripts/gothic_visuals.gd")

signal died(enemy: Node3D)
signal health_changed(current: float, maximum: float)

@export var max_health: float = 90.0
@export var chase_speed: float = 2.7
@export var attack_range: float = 1.75
@export var attack_damage: float = 9.0
@export var attack_cooldown: float = 1.35
@export var experience_reward: int = 25
@export var visual_tint: Color = Color(0.19, 0.08, 0.12, 1.0)

var health: float = 90.0
var is_dead: bool = false
var _attack_timer: float = 0.0
var _gravity: float = 20.0
var _visual_clock: float = 0.0
var _sentinel_visual: Node3D
var _core_material: StandardMaterial3D


func _ready() -> void:
	health = max_health
	add_to_group("enemies")
	_build_visual()


func _process(delta: float) -> void:
	if not is_instance_valid(_sentinel_visual):
		return
	_visual_clock += delta
	_sentinel_visual.position.y = 0.04 + sin(_visual_clock * 1.7) * 0.035
	if is_instance_valid(_core_material):
		_core_material.emission_energy_multiplier = 1.05 + (sin(_visual_clock * 2.6) + 1.0) * 0.28


func _physics_process(delta: float) -> void:
	if is_dead:
		return

	_attack_timer = maxf(0.0, _attack_timer - delta)
	var player := get_tree().get_first_node_in_group("player") as Node3D
	_update_combat_intent(delta, player)

	if not is_on_floor():
		velocity.y -= _gravity * delta
	else:
		velocity.y = 0.0
	move_and_slide()


func _update_combat_intent(delta: float, player: Node3D) -> void:
	if not is_instance_valid(player) or not bool(player.get("is_alive")):
		velocity.x = move_toward(velocity.x, 0.0, 12.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, 12.0 * delta)
		return

	var offset := player.global_position - global_position
	var planar_offset := Vector3(offset.x, 0.0, offset.z)
	var distance := planar_offset.length()
	if distance > attack_range:
		var direction := planar_offset.normalized()
		velocity.x = direction.x * chase_speed
		velocity.z = direction.z * chase_speed
		if direction.length_squared() > 0.001:
			look_at(global_position + direction, Vector3.UP)
	else:
		velocity.x = move_toward(velocity.x, 0.0, 14.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, 14.0 * delta)
		if _attack_timer <= 0.0 and player.has_method("take_damage"):
			player.call("take_damage", attack_damage)
			_attack_timer = attack_cooldown


func take_damage(amount: float, attacker: Node = null) -> bool:
	if is_dead or not is_finite(amount) or amount <= 0.0:
		return false

	health = maxf(0.0, health - amount)
	health_changed.emit(health, max_health)
	if health <= 0.0:
		is_dead = true
		set_physics_process(false)
		if is_instance_valid(attacker) and attacker.has_method("gain_experience"):
			attacker.call("gain_experience", experience_reward)
		died.emit(self)
		queue_free()
	return true


func _build_visual() -> void:
	if get_node_or_null("SentinelVisual") != null:
		return
	_sentinel_visual = Node3D.new()
	_sentinel_visual.name = "SentinelVisual"
	add_child(_sentinel_visual)

	var armor := VISUALS.metal_material(Color("#25242c"))
	var dark_cloth := VISUALS.cloth_material(Color("#17151c"))
	var bone := VISUALS.metal_material(Color("#665a50"))
	_core_material = VISUALS.emissive_material(visual_tint, 1.05)

	var torso_mesh := CapsuleMesh.new()
	torso_mesh.radius = 0.43
	torso_mesh.height = 1.75
	var torso := MeshInstance3D.new()
	torso.name = "SentinelTorso"
	torso.mesh = torso_mesh
	torso.position.y = 1.0
	torso.material_override = dark_cloth
	_sentinel_visual.add_child(torso)

	VISUALS.add_box(_sentinel_visual, "SentinelBreastplate",
		Vector3(0.0, 1.12, -0.24), Vector3(0.72, 0.66, 0.19), armor)
	VISUALS.add_box(_sentinel_visual, "SentinelBreastRidge",
		Vector3(0.0, 1.13, -0.35), Vector3(0.09, 0.58, 0.035), bone)
	VISUALS.add_sphere(_sentinel_visual, "SentinelCore",
		Vector3(0.0, 1.18, -0.39), 0.14, _core_material)
	VISUALS.add_sphere(_sentinel_visual, "SentinelShoulderLeft",
		Vector3(-0.48, 1.38, 0.0), 0.27, armor)
	VISUALS.add_sphere(_sentinel_visual, "SentinelShoulderRight",
		Vector3(0.48, 1.38, 0.0), 0.27, armor)

	var helm := SphereMesh.new()
	helm.radius = 0.28
	helm.height = 0.54
	var head := MeshInstance3D.new()
	head.name = "SentinelHelm"
	head.mesh = helm
	head.position = Vector3(0.0, 1.86, -0.03)
	head.material_override = bone
	_sentinel_visual.add_child(head)
	VISUALS.add_box(_sentinel_visual, "SentinelFaceplate",
		Vector3(0.0, 1.78, -0.285), Vector3(0.35, 0.16, 0.08), armor)
	var eye_material := VISUALS.emissive_material(visual_tint.lightened(0.3), 1.45)
	VISUALS.add_box(_sentinel_visual, "SentinelEyeLeft",
		Vector3(-0.105, 1.88, -0.3), Vector3(0.085, 0.035, 0.035), eye_material)
	VISUALS.add_box(_sentinel_visual, "SentinelEyeRight",
		Vector3(0.105, 1.88, -0.3), Vector3(0.085, 0.035, 0.035), eye_material)
	VISUALS.add_cone(_sentinel_visual, "SentinelHornLeft",
		Vector3(-0.2, 2.18, 0.0), 0.12, 0.52, bone)
	VISUALS.add_cone(_sentinel_visual, "SentinelHornRight",
		Vector3(0.2, 2.18, 0.0), 0.12, 0.52, bone)

	for side in [-1.0, 1.0]:
		var arm_mesh := CapsuleMesh.new()
		arm_mesh.radius = 0.12
		arm_mesh.height = 0.78
		var arm := MeshInstance3D.new()
		arm.name = "SentinelArm_%d" % int(side)
		arm.mesh = arm_mesh
		arm.position = Vector3(side * 0.47, 0.91, 0.0)
		arm.rotation.z = side * 0.18
		arm.material_override = dark_cloth
		_sentinel_visual.add_child(arm)
		var leg_mesh := CapsuleMesh.new()
		leg_mesh.radius = 0.15
		leg_mesh.height = 0.82
		var leg := MeshInstance3D.new()
		leg.name = "SentinelLeg_%d" % int(side)
		leg.mesh = leg_mesh
		leg.position = Vector3(side * 0.17, 0.23, 0.0)
		leg.material_override = armor
		_sentinel_visual.add_child(leg)
		VISUALS.add_box(_sentinel_visual, "SentinelBoot_%d" % int(side),
			Vector3(side * 0.17, 0.08, -0.1), Vector3(0.27, 0.16, 0.4), armor)

	VISUALS.add_box(_sentinel_visual, "SentinelCloak",
		Vector3(0.0, 0.83, 0.28), Vector3(0.86, 1.18, 0.08), dark_cloth)
	VISUALS.add_box(_sentinel_visual, "SentinelBelt",
		Vector3(0.0, 0.62, -0.02), Vector3(0.7, 0.13, 0.34), bone)
	VISUALS.add_cone(_sentinel_visual, "SentinelBlade",
		Vector3(0.61, 0.72, -0.15), 0.075, 1.05, bone)
