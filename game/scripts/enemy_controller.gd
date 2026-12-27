extends CharacterBody3D
class_name VampireEnemyController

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


func _ready() -> void:
	health = max_health
	add_to_group("enemies")
	_build_visual()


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
	var visual := MeshInstance3D.new()
	visual.name = "SentinelVisual"
	var mesh := CapsuleMesh.new()
	mesh.radius = 0.48
	mesh.height = 1.9
	visual.mesh = mesh
	visual.position.y = 0.95

	var material := StandardMaterial3D.new()
	material.albedo_color = visual_tint
	material.roughness = 0.72
	material.emission_enabled = true
	material.emission = visual_tint.lightened(0.22)
	visual.material_override = material
	add_child(visual)
