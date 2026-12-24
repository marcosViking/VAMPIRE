extends Node3D

const ARCHETYPE_HUMAN: StringName = &"human"
const ARCHETYPE_VAMPIRE: StringName = &"vampire"
const ARCHETYPE_WEREWOLF: StringName = &"werewolf"


func _ready() -> void:
	_rebuild()


func set_archetype(value: StringName) -> void:
	if value != ARCHETYPE_HUMAN and value != ARCHETYPE_VAMPIRE and value != ARCHETYPE_WEREWOLF:
		push_warning("Arquétipo visual desconhecido: %s" % String(value))
		return
	if archetype == value:
		return
	archetype = value
	_rebuild()


var archetype: StringName = ARCHETYPE_HUMAN


func _rebuild() -> void:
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
	var cloth := Color(0.12, 0.15, 0.20, 1.0)
	var armor := Color(0.27, 0.32, 0.39, 1.0)
	var skin := Color(0.58, 0.43, 0.34, 1.0)
	var leather := Color(0.16, 0.095, 0.065, 1.0)

	_add_capsule("HumanTorso", 0.26, 1.02, Vector3(0.0, 0.92, 0.0), cloth)
	_add_box("HumanShoulders", Vector3(0.66, 0.20, 0.30), Vector3(0.0, 1.30, 0.0), armor)
	_add_box("HumanBelt", Vector3(0.48, 0.12, 0.32), Vector3(0.0, 0.48, 0.0), leather)
	_add_sphere("HumanHead", 0.20, Vector3(0.0, 1.63, 0.0), skin)
	_add_capsule("HumanArmLeft", 0.10, 0.72, Vector3(-0.38, 0.95, 0.0), cloth, Vector3(0.0, 0.0, -0.16))
	_add_capsule("HumanArmRight", 0.10, 0.72, Vector3(0.38, 0.95, 0.0), cloth, Vector3(0.0, 0.0, 0.16))
	_add_capsule("HumanLegLeft", 0.13, 0.82, Vector3(-0.15, 0.20, 0.0), armor)
	_add_capsule("HumanLegRight", 0.13, 0.82, Vector3(0.15, 0.20, 0.0), armor)
	_add_box("HumanBootLeft", Vector3(0.24, 0.14, 0.38), Vector3(-0.15, 0.07, -0.06), leather)
	_add_box("HumanBootRight", Vector3(0.24, 0.14, 0.38), Vector3(0.15, 0.07, -0.06), leather)


func _build_vampire() -> void:
	var coat := Color(0.035, 0.035, 0.055, 1.0)
	var wine := Color(0.28, 0.025, 0.075, 1.0)
	var skin := Color(0.76, 0.69, 0.65, 1.0)
	var trim := Color(0.44, 0.31, 0.19, 1.0)

	_add_capsule("VampireTorso", 0.23, 1.08, Vector3(0.0, 0.96, 0.0), coat)
	_add_box("VampireCoatLeft", Vector3(0.17, 0.88, 0.20), Vector3(-0.16, 0.55, 0.12), coat)
	_add_box("VampireCoatRight", Vector3(0.17, 0.88, 0.20), Vector3(0.16, 0.55, 0.12), coat)
	_add_box("VampireCoatLining", Vector3(0.16, 0.76, 0.055), Vector3(0.0, 0.60, -0.12), wine)
	_add_box("VampireCollarLeft", Vector3(0.15, 0.34, 0.10), Vector3(-0.15, 1.42, -0.02), wine, Vector3(0.0, 0.0, -0.34))
	_add_box("VampireCollarRight", Vector3(0.15, 0.34, 0.10), Vector3(0.15, 1.42, -0.02), wine, Vector3(0.0, 0.0, 0.34))
	_add_box("VampireSash", Vector3(0.44, 0.10, 0.31), Vector3(0.0, 0.80, -0.02), trim)
	_add_sphere("VampireHead", 0.19, Vector3(0.0, 1.67, 0.0), skin)
	_add_capsule("VampireArmLeft", 0.09, 0.76, Vector3(-0.34, 0.95, 0.0), coat, Vector3(0.0, 0.0, -0.12))
	_add_capsule("VampireArmRight", 0.09, 0.76, Vector3(0.34, 0.95, 0.0), coat, Vector3(0.0, 0.0, 0.12))
	_add_capsule("VampireLegLeft", 0.12, 0.92, Vector3(-0.13, 0.17, 0.0), coat)
	_add_capsule("VampireLegRight", 0.12, 0.92, Vector3(0.13, 0.17, 0.0), coat)


func _build_werewolf() -> void:
	var fur := Color(0.19, 0.17, 0.16, 1.0)
	var fur_light := Color(0.31, 0.28, 0.25, 1.0)
	var muzzle_color := Color(0.10, 0.085, 0.08, 1.0)
	var claw := Color(0.68, 0.60, 0.48, 1.0)

	_add_capsule("WerewolfTorso", 0.36, 1.02, Vector3(0.0, 1.00, 0.0), fur)
	_add_sphere("WerewolfShoulderLeft", 0.25, Vector3(-0.32, 1.26, 0.0), fur_light)
	_add_sphere("WerewolfShoulderRight", 0.25, Vector3(0.32, 1.26, 0.0), fur_light)
	_add_sphere("WerewolfHead", 0.27, Vector3(0.0, 1.68, -0.04), fur_light)
	_add_box("WerewolfMuzzle", Vector3(0.22, 0.17, 0.28), Vector3(0.0, 1.57, -0.25), muzzle_color)
	_add_cone("WerewolfEarLeft", 0.12, 0.28, Vector3(-0.18, 1.92, 0.02), fur_light)
	_add_cone("WerewolfEarRight", 0.12, 0.28, Vector3(0.18, 1.92, 0.02), fur_light)
	_add_capsule("WerewolfArmLeft", 0.15, 0.82, Vector3(-0.47, 0.88, 0.0), fur, Vector3(0.0, 0.0, -0.18))
	_add_capsule("WerewolfArmRight", 0.15, 0.82, Vector3(0.47, 0.88, 0.0), fur, Vector3(0.0, 0.0, 0.18))
	_add_capsule("WerewolfLegLeft", 0.17, 0.84, Vector3(-0.18, 0.18, 0.04), fur)
	_add_capsule("WerewolfLegRight", 0.17, 0.84, Vector3(0.18, 0.18, 0.04), fur)
	_add_cone("WerewolfClawLeft", 0.055, 0.20, Vector3(-0.50, 0.46, -0.15), claw)
	_add_cone("WerewolfClawRight", 0.055, 0.20, Vector3(0.50, 0.46, -0.15), claw)


func _add_capsule(
	part_name: String,
	radius: float,
	height: float,
	position: Vector3,
	color: Color,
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
	color: Color
) -> MeshInstance3D:
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	return _add_mesh(part_name, mesh, position, Vector3.ZERO, color)


func _add_box(
	part_name: String,
	size: Vector3,
	position: Vector3,
	color: Color,
	rotation: Vector3 = Vector3.ZERO
) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	return _add_mesh(part_name, mesh, position, rotation, color)


func _add_cone(
	part_name: String,
	radius: float,
	height: float,
	position: Vector3,
	color: Color
) -> MeshInstance3D:
	var mesh := CylinderMesh.new()
	mesh.top_radius = 0.0
	mesh.bottom_radius = radius
	mesh.height = height
	return _add_mesh(part_name, mesh, position, Vector3.ZERO, color)


func _add_mesh(
	part_name: String,
	mesh: Mesh,
	position: Vector3,
	rotation: Vector3,
	color: Color
) -> MeshInstance3D:
	var instance := MeshInstance3D.new()
	instance.name = part_name
	instance.mesh = mesh
	instance.position = position
	instance.rotation = rotation
	instance.material_override = _make_material(color)
	add_child(instance)
	return instance


func _make_material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.82
	return material
