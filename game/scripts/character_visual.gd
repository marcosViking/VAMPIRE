extends Node3D

const ARCHETYPE_HUMAN: StringName = &"human"
const ARCHETYPE_VAMPIRE: StringName = &"vampire"
const ARCHETYPE_WEREWOLF: StringName = &"werewolf"

var _animated_limbs: Dictionary = {}
var _gait_clock: float = 0.0
var _animation_intensity: float = 0.0
var _view_model_root: Node3D
var _feral_state: bool = false
var _show_view_model: bool = false


func _ready() -> void:
	_rebuild()


func set_animation_speed(speed: float) -> void:
	_animation_intensity = clampf(speed / 5.0, 0.0, 1.0) if is_finite(speed) else 0.0


func _process(delta: float) -> void:
	_gait_clock += delta * lerpf(2.5, 10.0, _animation_intensity)
	for limb_variant in _animated_limbs.keys():
		var limb := limb_variant as MeshInstance3D
		if not is_instance_valid(limb):
			continue
		var details: Dictionary = _animated_limbs[limb_variant]
		var base_rotation: Vector3 = details.base_rotation
		var phase: float = float(details.phase)
		var amplitude: float = float(details.amplitude) * _animation_intensity
		var animated_rotation := base_rotation
		animated_rotation.x += sin(_gait_clock + phase) * amplitude
		limb.rotation = animated_rotation
	if is_instance_valid(_view_model_root):
		var bob := sin(_gait_clock * 0.5) * 0.006 * _animation_intensity
		_view_model_root.position.y = bob


func set_archetype(value: StringName) -> void:
	if value != ARCHETYPE_HUMAN and value != ARCHETYPE_VAMPIRE and value != ARCHETYPE_WEREWOLF:
		push_warning("Arquétipo visual desconhecido: %s" % String(value))
		return
	if archetype == value:
		return
	archetype = value
	_rebuild()
	_build_view_model()


func set_feral_state(active: bool) -> void:
	if _feral_state == active:
		return
	_feral_state = active
	if archetype == ARCHETYPE_WEREWOLF:
		_rebuild()
		_build_view_model()


func set_first_person_visible(visible: bool) -> void:
	_show_view_model = visible
	if not is_instance_valid(_view_model_root):
		_build_view_model()
	if is_instance_valid(_view_model_root):
		_view_model_root.visible = _show_view_model


var archetype: StringName = ARCHETYPE_HUMAN


func _rebuild() -> void:
	_animated_limbs.clear()
	for child in get_children():
		remove_child(child)
		child.free()

	match archetype:
		ARCHETYPE_HUMAN:
			_build_human()
		ARCHETYPE_VAMPIRE:
			_build_vampire()
		ARCHETYPE_WEREWOLF:
			_build_werewolf()


func _build_human() -> void:
	var cloth := _make_material(Color("#252a32"), 0.88)
	var armor := _make_material(Color("#48515d"), 0.46, 0.66)
	var dark_armor := _make_material(Color("#242a34"), 0.52, 0.78)
	var leather := _make_material(Color("#39251b"), 0.9)
	var skin := _make_material(Color("#9c7562"), 0.82)
	var brass := _make_material(Color("#927248"), 0.34, 0.72)
	var linen := _make_material(Color("#b3a58d"), 0.93)

	_add_capsule("HumanTorso", 0.27, 1.0, Vector3(0.0, 0.98, 0.0), cloth)
	_add_box("HumanTunicFront", Vector3(0.42, 0.72, 0.10), Vector3(0.0, 1.02, -0.17), linen)
	_add_box("HumanChestplate", Vector3(0.62, 0.62, 0.18), Vector3(0.0, 1.16, -0.13), armor)
	_add_box("HumanChestRidge", Vector3(0.075, 0.55, 0.05), Vector3(0.0, 1.18, -0.235), brass)
	_add_box("HumanBelt", Vector3(0.52, 0.12, 0.34), Vector3(0.0, 0.60, 0.0), leather)
	_add_box("HumanBuckle", Vector3(0.13, 0.14, 0.04), Vector3(0.0, 0.60, -0.19), brass)
	_add_box("HumanShoulders", Vector3(0.78, 0.18, 0.34), Vector3(0.0, 1.42, 0.0), dark_armor)
	_add_sphere("HumanPauldronLeft", 0.22, Vector3(-0.39, 1.34, 0.0), armor, Vector3(1.0, 0.82, 1.0))
	_add_sphere("HumanPauldronRight", 0.22, Vector3(0.39, 1.34, 0.0), armor, Vector3(1.0, 0.82, 1.0))
	_add_box("HumanBackCloak", Vector3(0.68, 0.98, 0.12), Vector3(0.0, 0.77, 0.22), cloth, Vector3(-0.12, 0.0, 0.0))
	_add_capsule("HumanNeck", 0.095, 0.28, Vector3(0.0, 1.55, 0.0), skin)
	_add_sphere("HumanHead", 0.205, Vector3(0.0, 1.76, -0.015), skin, Vector3(0.92, 1.0, 0.9))
	_add_sphere("HumanHair", 0.205, Vector3(0.0, 1.87, 0.02), cloth, Vector3(1.0, 0.55, 1.0))
	_add_sphere("HumanEyeLeft", 0.035, Vector3(-0.075, 1.78, -0.192), dark_armor)
	_add_sphere("HumanEyeRight", 0.035, Vector3(0.075, 1.78, -0.192), dark_armor)
	_add_capsule("HumanArmLeft", 0.105, 0.72, Vector3(-0.42, 0.99, 0.0), cloth, Vector3(0.0, 0.0, -0.16))
	_add_capsule("HumanArmRight", 0.105, 0.72, Vector3(0.42, 0.99, 0.0), cloth, Vector3(0.0, 0.0, 0.16))
	_add_box("HumanBracerLeft", Vector3(0.19, 0.31, 0.23), Vector3(-0.46, 0.72, -0.03), dark_armor)
	_add_box("HumanBracerRight", Vector3(0.19, 0.31, 0.23), Vector3(0.46, 0.72, -0.03), dark_armor)
	_add_capsule("HumanLegLeft", 0.135, 0.83, Vector3(-0.16, 0.23, 0.0), dark_armor)
	_add_capsule("HumanLegRight", 0.135, 0.83, Vector3(0.16, 0.23, 0.0), dark_armor)
	_add_box("HumanBootLeft", Vector3(0.27, 0.16, 0.42), Vector3(-0.16, 0.08, -0.08), leather)
	_add_box("HumanBootRight", Vector3(0.27, 0.16, 0.42), Vector3(0.16, 0.08, -0.08), leather)
	_add_box("HumanSwordSheath", Vector3(0.11, 0.78, 0.14), Vector3(0.48, 0.61, 0.20), leather, Vector3(0.0, 0.0, -0.25))
	_add_box("HumanSwordPommel", Vector3(0.11, 0.12, 0.11), Vector3(0.48, 1.02, -0.02), brass)


func _build_vampire() -> void:
	var coat := _make_material(Color("#11131a"), 0.9)
	var wine := _make_material(Color("#521d33"), 0.82)
	var lining := _make_material(Color("#8b304c"), 0.88)
	var skin := _make_material(Color("#c1b0a8"), 0.87)
	var trim := _make_material(Color("#92734e"), 0.38, 0.72)
	var shirt := _make_material(Color("#d0c4b2"), 0.92)
	var eye_glow := _make_material(Color("#b52c4a"), 0.25, 0.12, Color("#a81d3c"), 1.65)

	_add_capsule("VampireTorso", 0.245, 1.08, Vector3(0.0, 0.98, 0.0), coat)
	_add_box("VampireShirt", Vector3(0.32, 0.65, 0.08), Vector3(0.0, 1.08, -0.17), shirt)
	_add_box("VampireVest", Vector3(0.42, 0.56, 0.11), Vector3(0.0, 1.08, -0.22), coat)
	_add_box("VampireCoatLeft", Vector3(0.19, 1.22, 0.22), Vector3(-0.19, 0.61, -0.02), coat, Vector3(0.0, 0.0, -0.05))
	_add_box("VampireCoatRight", Vector3(0.19, 1.22, 0.22), Vector3(0.19, 0.61, -0.02), coat, Vector3(0.0, 0.0, 0.05))
	_add_box("VampireCoatLining", Vector3(0.12, 0.98, 0.045), Vector3(0.0, 0.65, -0.145), lining)
	_add_box("VampireCoatTailLeft", Vector3(0.24, 0.66, 0.18), Vector3(-0.17, 0.26, 0.03), wine, Vector3(0.0, 0.0, -0.12))
	_add_box("VampireCoatTailRight", Vector3(0.24, 0.66, 0.18), Vector3(0.17, 0.26, 0.03), wine, Vector3(0.0, 0.0, 0.12))
	_add_box("VampireCollarLeft", Vector3(0.18, 0.4, 0.12), Vector3(-0.15, 1.44, -0.08), wine, Vector3(0.0, 0.0, -0.42))
	_add_box("VampireCollarRight", Vector3(0.18, 0.4, 0.12), Vector3(0.15, 1.44, -0.08), wine, Vector3(0.0, 0.0, 0.42))
	_add_box("VampireSash", Vector3(0.49, 0.12, 0.32), Vector3(0.0, 0.72, 0.0), trim)
	_add_sphere("VampireMedallion", 0.095, Vector3(0.0, 1.19, -0.285), trim)
	_add_box("VampireCape", Vector3(0.92, 1.38, 0.07), Vector3(0.0, 0.95, 0.26), coat, Vector3(0.12, 0.0, 0.0))
	_add_box("VampireCapeLining", Vector3(0.79, 1.2, 0.025), Vector3(0.0, 0.92, 0.215), wine)
	_add_capsule("VampireNeck", 0.09, 0.26, Vector3(0.0, 1.55, 0.0), skin)
	_add_sphere("VampireHead", 0.19, Vector3(0.0, 1.74, -0.02), skin, Vector3(0.94, 1.05, 0.88))
	_add_sphere("VampireHair", 0.20, Vector3(0.0, 1.85, 0.0), coat, Vector3(1.05, 0.55, 1.0))
	_add_sphere("VampireEyeLeft", 0.037, Vector3(-0.072, 1.76, -0.186), eye_glow)
	_add_sphere("VampireEyeRight", 0.037, Vector3(0.072, 1.76, -0.186), eye_glow)
	_add_cone("VampireFangLeft", 0.026, 0.105, Vector3(-0.055, 1.62, -0.2), shirt)
	_add_cone("VampireFangRight", 0.026, 0.105, Vector3(0.055, 1.62, -0.2), shirt)
	_add_capsule("VampireArmLeft", 0.095, 0.78, Vector3(-0.36, 0.96, 0.0), coat, Vector3(0.0, 0.0, -0.12))
	_add_capsule("VampireArmRight", 0.095, 0.78, Vector3(0.36, 0.96, 0.0), coat, Vector3(0.0, 0.0, 0.12))
	_add_box("VampireCuffLeft", Vector3(0.2, 0.13, 0.23), Vector3(-0.39, 0.62, -0.02), trim)
	_add_box("VampireCuffRight", Vector3(0.2, 0.13, 0.23), Vector3(0.39, 0.62, -0.02), trim)
	_add_capsule("VampireLegLeft", 0.12, 0.92, Vector3(-0.13, 0.17, 0.0), coat)
	_add_capsule("VampireLegRight", 0.12, 0.92, Vector3(0.13, 0.17, 0.0), coat)
	_add_box("VampireBootLeft", Vector3(0.23, 0.14, 0.38), Vector3(-0.13, 0.07, -0.06), coat)
	_add_box("VampireBootRight", Vector3(0.23, 0.14, 0.38), Vector3(0.13, 0.07, -0.06), coat)


func _build_werewolf() -> void:
	var growth := 1.0 if not _feral_state else 1.16
	var fur := _make_material(Color("#28272a"), 0.96)
	var fur_light := _make_material(Color("#51464a"), 0.94)
	var muzzle_color := _make_material(Color("#151317"), 0.82)
	var claw := _make_material(Color("#c2b7a5"), 0.38, 0.32)
	var eye_glow := _make_material(Color("#d47a3a"), 0.26, 0.1, Color("#d35e2d"), 1.8)
	var leather := _make_material(Color("#392821"), 0.91)

	_add_capsule("WerewolfTorso", 0.37 * growth, 1.1 * growth, Vector3(0.0, 1.0, 0.0), fur)
	_add_sphere("WerewolfChest", 0.37 * growth, Vector3(0.0, 1.23, -0.08), fur_light, Vector3(1.2, 0.9, 0.75))
	_add_sphere("WerewolfShoulderLeft", 0.27 * growth, Vector3(-0.36, 1.34, 0.0), fur_light)
	_add_sphere("WerewolfShoulderRight", 0.27 * growth, Vector3(0.36, 1.34, 0.0), fur_light)
	_add_sphere("WerewolfHead", 0.275 * growth, Vector3(0.0, 1.72, -0.05), fur_light, Vector3(1.05, 0.9, 1.0))
	_add_box("WerewolfMuzzle", Vector3(0.26, 0.19, 0.38), Vector3(0.0, 1.59, -0.27), muzzle_color)
	_add_sphere("WerewolfJaw", 0.15, Vector3(0.0, 1.49, -0.22), fur)
	_add_cone("WerewolfEarLeft", 0.13, 0.34, Vector3(-0.2, 1.99, 0.0), fur_light)
	_add_cone("WerewolfEarRight", 0.13, 0.34, Vector3(0.2, 1.99, 0.0), fur_light)
	_add_sphere("WerewolfEyeLeft", 0.04, Vector3(-0.105, 1.76, -0.285), eye_glow)
	_add_sphere("WerewolfEyeRight", 0.04, Vector3(0.105, 1.76, -0.285), eye_glow)
	_add_cone("WerewolfFangLeft", 0.045, 0.19, Vector3(-0.12, 1.52, -0.35), claw)
	_add_cone("WerewolfFangRight", 0.045, 0.19, Vector3(0.12, 1.52, -0.35), claw)
	_add_capsule("WerewolfArmLeft", 0.16 * growth, 0.9 * growth, Vector3(-0.5, 0.88, 0.0), fur, Vector3(0.0, 0.0, -0.2))
	_add_capsule("WerewolfArmRight", 0.16 * growth, 0.9 * growth, Vector3(0.5, 0.88, 0.0), fur, Vector3(0.0, 0.0, 0.2))
	_add_box("WerewolfBracerLeft", Vector3(0.23, 0.22, 0.31), Vector3(-0.54, 0.55, -0.02), leather)
	_add_box("WerewolfBracerRight", Vector3(0.23, 0.22, 0.31), Vector3(0.54, 0.55, -0.02), leather)
	_add_capsule("WerewolfLegLeft", 0.18 * growth, 0.9 * growth, Vector3(-0.2, 0.18, 0.04), fur)
	_add_capsule("WerewolfLegRight", 0.18 * growth, 0.9 * growth, Vector3(0.2, 0.18, 0.04), fur)
	_add_box("WerewolfPawLeft", Vector3(0.32, 0.18, 0.48), Vector3(-0.2, 0.07, -0.11), muzzle_color)
	_add_box("WerewolfPawRight", Vector3(0.32, 0.18, 0.48), Vector3(0.2, 0.07, -0.11), muzzle_color)
	for index in range(4):
		var claw_x := -0.64 + float(index) * 0.085
		_add_cone("WerewolfClawLeft_%d" % index, 0.035, 0.22, Vector3(claw_x, 0.46, -0.19), claw)
		_add_cone("WerewolfClawRight_%d" % index, 0.035, 0.22, Vector3(-claw_x, 0.46, -0.19), claw)
	for index in range(5):
		var x := -0.26 + float(index) * 0.13
		_add_cone("WerewolfMane_%d" % index, 0.095, 0.31, Vector3(x, 1.35, 0.24), fur_light)
	if _feral_state:
		var aura := _make_material(Color("#7b2836"), 0.45, 0.1, Color("#a22c46"), 0.55)
		_add_sphere("WerewolfFeralAura", 0.72, Vector3(0.0, 1.05, 0.0), aura, Vector3(1.0, 1.25, 0.78))


func _build_view_model() -> void:
	var player := get_parent()
	if player == null:
		return
	var camera := player.get_node_or_null("FirstPersonPivot/FirstPersonCamera") as Camera3D
	if camera == null:
		push_warning("Câmera de primeira pessoa ainda não está disponível para o view model.")
		return
	if is_instance_valid(_view_model_root):
		var old_parent := _view_model_root.get_parent()
		if old_parent != null:
			old_parent.remove_child(_view_model_root)
		_view_model_root.free()
	_view_model_root = Node3D.new()
	_view_model_root.name = "FirstPersonArmsAndHands"
	_view_model_root.position = Vector3(0.0, 0.0, 0.0)
	_view_model_root.visible = _show_view_model
	camera.add_child(_view_model_root)
	var sleeve_color := Color("#27252c")
	var skin_color := Color("#977261")
	var metal_color := Color("#4a4b53")
	match archetype:
		ARCHETYPE_HUMAN:
			_add_view_model_arm("HumanViewArmLeft", Vector3(-0.34, -0.32, -0.62), sleeve_color, skin_color)
			_add_view_model_arm("HumanViewArmRight", Vector3(0.34, -0.31, -0.64), sleeve_color, skin_color)
			_add_view_model_box("HumanCrossbowStock", Vector3(0.43, -0.43, -0.94), Vector3(0.13, 0.12, 0.82), metal_color)
			_add_view_model_box("HumanCrossbowGrip", Vector3(0.43, -0.53, -0.65), Vector3(0.11, 0.22, 0.13), Color("#39251b"))
			_add_view_model_box("HumanCrossbowBow", Vector3(0.43, -0.36, -0.88), Vector3(0.7, 0.055, 0.07), Color("#927248"))
			_add_view_model_box("HumanCrossbowBolt", Vector3(0.43, -0.37, -1.05), Vector3(0.035, 0.035, 0.62), Color("#c3b08a"))
		ARCHETYPE_VAMPIRE:
			_add_view_model_arm("VampireViewArmLeft", Vector3(-0.32, -0.32, -0.62), Color("#17131a"), Color("#c1b0a8"))
			_add_view_model_arm("VampireViewArmRight", Vector3(0.32, -0.30, -0.62), Color("#17131a"), Color("#c1b0a8"))
			_add_view_model_sphere("VampireBloodOrb", Vector3(0.28, -0.17, -0.98), 0.105,
				_make_material(Color("#9b1e42"), 0.18, 0.0, Color("#c5234c"), 2.0))
			_add_view_model_box("VampireRing", Vector3(0.29, -0.29, -0.82), Vector3(0.055, 0.04, 0.12), Color("#a58351"))
		ARCHETYPE_WEREWOLF:
			_add_view_model_arm("WerewolfViewArmLeft", Vector3(-0.35, -0.32, -0.62), Color("#30272a"), Color("#51464a"))
			_add_view_model_arm("WerewolfViewArmRight", Vector3(0.35, -0.30, -0.62), Color("#30272a"), Color("#51464a"))
			for index in range(4):
				_add_view_model_cone("WerewolfViewClaw_%d" % index,
					Vector3(0.42 + float(index) * 0.035, -0.35, -0.93), 0.035, 0.19, Color("#c2b7a5"))


func _add_view_model_arm(node_name: String, position: Vector3, sleeve: Color, skin: Color) -> void:
	var arm := CapsuleMesh.new()
	arm.radius = 0.105
	arm.height = 0.48
	var sleeve_instance := MeshInstance3D.new()
	sleeve_instance.name = node_name + "_Sleeve"
	sleeve_instance.mesh = arm
	sleeve_instance.position = position
	sleeve_instance.rotation_degrees = Vector3(-20.0, 0.0, 18.0 if position.x < 0.0 else -18.0)
	sleeve_instance.material_override = _make_material(sleeve, 0.9)
	_view_model_root.add_child(sleeve_instance)
	var hand := SphereMesh.new()
	hand.radius = 0.095
	hand.height = 0.19
	var hand_instance := MeshInstance3D.new()
	hand_instance.name = node_name + "_Hand"
	hand_instance.mesh = hand
	hand_instance.position = position + Vector3(0.0, -0.15, -0.16)
	hand_instance.material_override = _make_material(skin, 0.8)
	_view_model_root.add_child(hand_instance)


func _add_view_model_box(node_name: String, position: Vector3, size: Vector3, color: Color) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = mesh
	instance.position = position
	instance.material_override = _make_material(color, 0.58, 0.55)
	_view_model_root.add_child(instance)


func _add_view_model_sphere(node_name: String, position: Vector3, radius: float, material: Material) -> void:
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = mesh
	instance.position = position
	instance.material_override = material
	_view_model_root.add_child(instance)


func _add_view_model_cone(node_name: String, position: Vector3, radius: float, height: float, color: Color) -> void:
	var mesh := CylinderMesh.new()
	mesh.top_radius = 0.0
	mesh.bottom_radius = radius
	mesh.height = height
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = mesh
	instance.position = position
	instance.rotation_degrees.x = -35.0
	instance.material_override = _make_material(color, 0.38, 0.2)
	_view_model_root.add_child(instance)


func _add_capsule(
	part_name: String,
	radius: float,
	height: float,
	position: Vector3,
	color: Material,
	rotation: Vector3 = Vector3.ZERO
) -> MeshInstance3D:
	var mesh := CapsuleMesh.new()
	mesh.radius = radius
	mesh.height = height
	return _add_mesh(part_name, mesh, position, rotation, color)


func _add_sphere(
	part_name: String,
	radius: float,
	position: Vector3,
	material: Material,
	scale: Vector3 = Vector3.ONE
) -> MeshInstance3D:
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	var instance := _add_mesh(part_name, mesh, position, Vector3.ZERO, material)
	instance.scale = scale
	return instance


func _add_box(
	part_name: String,
	size: Vector3,
	position: Vector3,
	material: Material,
	rotation: Vector3 = Vector3.ZERO
) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	return _add_mesh(part_name, mesh, position, rotation, material)


func _add_cone(
	part_name: String,
	radius: float,
	height: float,
	position: Vector3,
	material: Material
) -> MeshInstance3D:
	var mesh := CylinderMesh.new()
	mesh.top_radius = 0.0
	mesh.bottom_radius = radius
	mesh.height = height
	return _add_mesh(part_name, mesh, position, Vector3.ZERO, material)


func _add_mesh(
	part_name: String,
	mesh: Mesh,
	position: Vector3,
	rotation: Vector3,
	material: Material
) -> MeshInstance3D:
	var instance := MeshInstance3D.new()
	instance.name = part_name
	instance.mesh = mesh
	instance.position = position
	instance.rotation = rotation
	instance.material_override = material
	add_child(instance)
	if part_name.contains("Arm") or part_name.contains("Leg"):
		_animated_limbs[instance] = {
			"base_rotation": rotation,
			"phase": PI if part_name.ends_with("Right") else 0.0,
			"amplitude": 0.2 if part_name.contains("Arm") else 0.34
		}
	return instance


func _make_material(
	color: Color,
	roughness: float,
	metallic: float = 0.0,
	emission: Color = Color.BLACK,
	emission_energy: float = 0.0
) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = roughness
	material.metallic = metallic
	if emission_energy > 0.0:
		material.emission_enabled = true
		material.emission = emission
		material.emission_energy_multiplier = emission_energy
	return material
