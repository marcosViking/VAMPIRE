extends Node
class_name VampireCampaignDirector

signal campaign_updated

const CATALOG_SCRIPT = preload("res://scripts/campaign_catalog.gd")
const SAVE_PATH: String = "user://saves/campaign.cfg"
const SAVE_VERSION: int = 1

var current_mission_index: int = 0
var completed_mission_ids: Array[String] = []
var campaign_complete: bool = false


func _ready() -> void:
	load_progress()


func current_mission() -> Dictionary:
	return CATALOG_SCRIPT.mission_at(current_mission_index)


func current_region() -> Dictionary:
	var mission := current_mission()
	return CATALOG_SCRIPT.region_by_id(String(mission.get("region_id", "")))


func is_current_mission_complete() -> bool:
	var mission := current_mission()
	var mission_id := String(mission.get("id", ""))
	return not mission_id.is_empty() and completed_mission_ids.has(mission_id)


func mark_current_mission_complete(save_path: String = SAVE_PATH) -> bool:
	if campaign_complete or is_current_mission_complete():
		return false
	var mission := current_mission()
	var mission_id := String(mission.get("id", ""))
	if mission_id.is_empty():
		return false
	completed_mission_ids.append(mission_id)
	campaign_complete = completed_mission_ids.size() == CATALOG_SCRIPT.mission_count()
	if not save_progress(save_path):
		completed_mission_ids.erase(mission_id)
		campaign_complete = false
		return false
	campaign_updated.emit()
	return true


func advance_to_next_mission(save_path: String = SAVE_PATH) -> bool:
	if campaign_complete or not is_current_mission_complete():
		return false
	if current_mission_index >= CATALOG_SCRIPT.mission_count() - 1:
		campaign_complete = true
		save_progress(save_path)
		campaign_updated.emit()
		return false
	current_mission_index += 1
	if not save_progress(save_path):
		current_mission_index -= 1
		return false
	campaign_updated.emit()
	return true


func progress_summary() -> Dictionary:
	var mission := current_mission()
	return {
		"current_index": current_mission_index,
		"total_missions": CATALOG_SCRIPT.mission_count(),
		"completed_count": completed_mission_ids.size(),
		"chapter_index": int(mission.get("chapter_index", 0)),
		"chapter_mission": int(mission.get("chapter_mission", 1)),
		"campaign_complete": campaign_complete
	}


func save_progress(save_path: String = SAVE_PATH) -> bool:
	if save_path.strip_edges().is_empty():
		return false
	var parent_directory := save_path.get_base_dir()
	if parent_directory.is_empty():
		return false
	var absolute_directory := ProjectSettings.globalize_path(parent_directory)
	if (
		DirAccess.make_dir_recursive_absolute(absolute_directory) != OK
		and not DirAccess.dir_exists_absolute(absolute_directory)
	):
		return false
	var config := ConfigFile.new()
	config.set_value("meta", "schema_version", SAVE_VERSION)
	config.set_value("campaign", "current_mission_index", current_mission_index)
	config.set_value("campaign", "completed_mission_ids", PackedStringArray(completed_mission_ids))
	config.set_value("campaign", "campaign_complete", campaign_complete)
	return config.save(save_path) == OK


func load_progress(save_path: String = SAVE_PATH) -> bool:
	if not FileAccess.file_exists(save_path):
		return false
	var config := ConfigFile.new()
	if config.load(save_path) != OK:
		return false

	var schema: Variant = config.get_value("meta", "schema_version", null)
	var raw_index: Variant = config.get_value("campaign", "current_mission_index", null)
	var raw_ids: Variant = config.get_value("campaign", "completed_mission_ids", null)
	var raw_complete: Variant = config.get_value("campaign", "campaign_complete", null)
	if typeof(schema) != TYPE_INT or int(schema) != SAVE_VERSION:
		return false
	if typeof(raw_index) != TYPE_INT:
		return false
	if int(raw_index) < 0 or int(raw_index) >= CATALOG_SCRIPT.mission_count():
		return false
	if typeof(raw_complete) != TYPE_BOOL:
		return false
	if not (raw_ids is Array or raw_ids is PackedStringArray):
		return false

	var known_ids: Dictionary = {}
	for index in range(CATALOG_SCRIPT.mission_count()):
		var candidate := CATALOG_SCRIPT.mission_at(index)
		known_ids[String(candidate.get("id", ""))] = true

	var validated_ids: Array[String] = []
	for raw_id in raw_ids:
		if typeof(raw_id) != TYPE_STRING:
			return false
		var mission_id := String(raw_id)
		if not known_ids.has(mission_id) or validated_ids.has(mission_id):
			return false
		validated_ids.append(mission_id)

	for index in range(int(raw_index)):
		var previous := CATALOG_SCRIPT.mission_at(index)
		if not validated_ids.has(String(previous.get("id", ""))):
			return false
	for mission_id in validated_ids:
		if CATALOG_SCRIPT.index_for_id(mission_id) > int(raw_index):
			return false

	var is_complete_value := bool(raw_complete)
	if is_complete_value != (validated_ids.size() == CATALOG_SCRIPT.mission_count()):
		return false
	if is_complete_value and int(raw_index) != CATALOG_SCRIPT.mission_count() - 1:
		return false

	current_mission_index = int(raw_index)
	completed_mission_ids = validated_ids
	campaign_complete = is_complete_value
	campaign_updated.emit()
	return true


func reset_progress(save_path: String = SAVE_PATH) -> void:
	current_mission_index = 0
	completed_mission_ids.clear()
	campaign_complete = false
	var absolute_path := ProjectSettings.globalize_path(save_path)
	if FileAccess.file_exists(save_path):
		DirAccess.remove_absolute(absolute_path)
	campaign_updated.emit()
