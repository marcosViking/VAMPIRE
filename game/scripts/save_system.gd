extends RefCounted
class_name VampireSaveSystem

const SAVE_VERSION: int = 2
const PROFILE_SCRIPT = preload("res://scripts/character_profile.gd")


static func save_character(file_path: String, payload: Dictionary) -> bool:
	if file_path.strip_edges().is_empty() or not _is_valid_payload(payload):
		return false

	var parent_directory := file_path.get_base_dir()
	var absolute_directory := ProjectSettings.globalize_path(parent_directory)
	var directory_error := DirAccess.make_dir_recursive_absolute(absolute_directory)
	if directory_error != OK and directory_error != ERR_ALREADY_EXISTS:
		return false

	var config := ConfigFile.new()
	config.set_value("meta", "schema_version", SAVE_VERSION)
	config.set_value("character", "display_name", String(payload.display_name).strip_edges())
	config.set_value("character", "class_id", String(payload.character_class))
	config.set_value("character", "level", int(payload.level))
	config.set_value("character", "experience", int(payload.experience))
	config.set_value("character", "health", float(payload.health))
	config.set_value("character", "resource", float(payload.resource))
	config.set_value("character", "position", payload.position)
	return config.save(file_path) == OK


static func load_character(file_path: String) -> Dictionary:
	if file_path.strip_edges().is_empty():
		return {}

	var config := ConfigFile.new()
	if config.load(file_path) != OK:
		return {}

	var schema_value: Variant = config.get_value("meta", "schema_version", null)
	if typeof(schema_value) != TYPE_INT or int(schema_value) != SAVE_VERSION:
		return {}

	var payload := {
		"display_name": config.get_value("character", "display_name", ""),
		"character_class": StringName(config.get_value("character", "class_id", "")),
		"level": config.get_value("character", "level", 0),
		"experience": config.get_value("character", "experience", -1),
		"health": config.get_value("character", "health", -1.0),
		"resource": config.get_value("character", "resource", -1.0),
		"position": config.get_value("character", "position", Vector3(INF, INF, INF))
	}
	if not _is_valid_payload(payload):
		return {}
	return payload


static func _is_number(value: Variant) -> bool:
	return typeof(value) == TYPE_INT or typeof(value) == TYPE_FLOAT


static func _is_valid_display_name(value: Variant) -> bool:
	if typeof(value) != TYPE_STRING:
		return false

	var display_name := String(value).strip_edges()
	if display_name.length() < 2 or display_name.length() > 24:
		return false

	for index in range(display_name.length()):
		var codepoint := display_name.unicode_at(index)
		# Reject C0, DEL and C1 control characters.
		if codepoint < 32 or (codepoint >= 127 and codepoint <= 159):
			return false
	return true


static func _is_valid_payload(payload: Dictionary) -> bool:
	var selected_class := StringName(payload.get("character_class", ""))
	if not PROFILE_SCRIPT.is_valid_class(selected_class):
		return false
	if not _is_valid_display_name(payload.get("display_name", "")):
		return false

	var level_value: Variant = payload.get("level", 0)
	var experience_value: Variant = payload.get("experience", -1)
	var health_value: Variant = payload.get("health", -1.0)
	var resource_value: Variant = payload.get("resource", -1.0)
	var position_value: Variant = payload.get("position", Vector3(INF, INF, INF))

	if typeof(level_value) != TYPE_INT or typeof(experience_value) != TYPE_INT:
		return false
	if not _is_number(health_value) or not _is_number(resource_value):
		return false
	if int(level_value) < 1 or int(level_value) > 99:
		return false
	if int(experience_value) < 0 or int(experience_value) >= 100:
		return false
	if typeof(position_value) != TYPE_VECTOR3:
		return false

	var health := float(health_value)
	var resource := float(resource_value)
	var position: Vector3 = position_value
	if not is_finite(health) or not is_finite(resource):
		return false
	if health < 0.0 or resource < 0.0:
		return false
	if not is_finite(position.x) or not is_finite(position.y) or not is_finite(position.z):
		return false
	if absf(position.x) > 5000.0 or absf(position.y) > 5000.0 or absf(position.z) > 5000.0:
		return false

	var profile: Dictionary = PROFILE_SCRIPT.defaults_for(selected_class)
	var max_health: float = float(profile.max_health) + (int(level_value) - 1) * 10.0
	var max_resource: float = float(profile.max_resource) + (int(level_value) - 1) * 8.0
	return health <= max_health and resource <= max_resource
