extends SceneTree

const CATALOG = preload("res://scripts/campaign_catalog.gd")
const DIRECTOR = preload("res://scripts/campaign_director.gd")
const WORLD = preload("res://scripts/campaign_world.gd")
const TEST_SAVE = "user://campaign-system-test/nested/campaign.cfg"


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	if not _expect(CATALOG.region_count() == 5, "A campanha precisa conter cinco regiões."):
		return
	if not _expect(CATALOG.mission_count() == 15, "A campanha precisa conter quinze missões."):
		return

	var mission_ids: Dictionary = {}
	var missions_per_region: Dictionary = {}
	for index in range(CATALOG.mission_count()):
		var mission: Dictionary = CATALOG.mission_at(index)
		var mission_id := String(mission.get("id", ""))
		var region_id := String(mission.get("region_id", ""))
		if not _expect(not mission_id.is_empty() and not mission_ids.has(mission_id), "IDs precisam ser únicos."):
			return
		mission_ids[mission_id] = true
		missions_per_region[region_id] = int(missions_per_region.get(region_id, 0)) + 1
		if not _expect(not CATALOG.region_by_id(region_id).is_empty(), "Missão aponta para região inexistente."):
			return
		if not _expect(int(mission.get("enemy_count", 0)) > 0 and int(mission.get("completion_xp", 0)) > 0, "Missão precisa de alvo e XP."):
			return

	for region in CATALOG.all_regions():
		var region_id := String(region.get("id", ""))
		if not _expect(int(missions_per_region.get(region_id, 0)) == 3, "Cada região deve ter três missões."):
			return
		var world := WORLD.new() as Node3D
		root.add_child(world)
		var sample_mission: Dictionary = CATALOG.mission_at(0)
		sample_mission["region_id"] = region_id
		world.call("build_region", region, sample_mission)
		await process_frame
		if not _expect(world.get_node_or_null("Ground") != null, "Mapa precisa de chão com colisão."):
			return
		if not _expect(world.get_node_or_null("RegionLandmark_" + region_id) != null, "Mapa precisa do landmark regional."):
			return
		if not _expect(world.get_child_count() >= 8, "Mapa precisa conter cenário e limites."):
			return
		world.queue_free()
		await process_frame

	var director := DIRECTOR.new() as Node
	root.add_child(director)
	director.call("reset_progress", TEST_SAVE)
	if not _expect(int(director.get("current_mission_index")) == 0, "Nova campanha deve começar na primeira missão."):
		return
	if not _expect(bool(director.call("mark_current_mission_complete", TEST_SAVE)), "Missão atual deve poder ser concluída."):
		return
	if not _expect(not bool(director.call("mark_current_mission_complete", TEST_SAVE)), "Conclusão repetida deve ser rejeitada."):
		return

	var restored := DIRECTOR.new() as Node
	root.add_child(restored)
	if not _expect(bool(restored.call("load_progress", TEST_SAVE)), "Save válido deve carregar."):
		return
	if not _expect(restored.get("completed_mission_ids").size() == 1, "Load deve restaurar missão concluída."):
		return
	restored.queue_free()
	await process_frame

	for index in range(1, CATALOG.mission_count()):
		if not _expect(bool(director.call("advance_to_next_mission", TEST_SAVE)), "Avanço sequencial deve funcionar."):
			return
		if not _expect(int(director.get("current_mission_index")) == index, "Índice deve avançar uma missão por vez."):
			return
		if not _expect(bool(director.call("mark_current_mission_complete", TEST_SAVE)), "Cada missão deve poder ser concluída."):
			return

	if not _expect(bool(director.get("campaign_complete")), "A missão 15 encerra a campanha."):
		return
	if not _expect(director.get("completed_mission_ids").size() == 15, "Devem existir quinze conclusões registradas."):
		return
	if not _expect(not bool(director.call("advance_to_next_mission", TEST_SAVE)), "Não pode existir missão 16."):
		return

	var completed_restore := DIRECTOR.new() as Node
	root.add_child(completed_restore)
	if not _expect(bool(completed_restore.call("load_progress", TEST_SAVE)), "Campanha concluída deve sobreviver ao reinício."):
		return
	if not _expect(bool(completed_restore.get("campaign_complete")), "Load deve restaurar o estado de campanha concluída."):
		return
	if not _expect(completed_restore.get("completed_mission_ids").size() == 15, "Load deve restaurar as quinze missões concluídas."):
		return
	completed_restore.queue_free()
	await process_frame

	var invalid := ConfigFile.new()
	invalid.set_value("meta", "schema_version", 999)
	invalid.set_value("campaign", "current_mission_index", 0)
	invalid.set_value("campaign", "completed_mission_ids", PackedStringArray())
	invalid.set_value("campaign", "campaign_complete", false)
	if not _expect(invalid.save("user://campaign-invalid-schema.cfg") == OK, "Fixture de schema inválido deve salvar."):
		return
	if not _expect(not bool(director.call("load_progress", "user://campaign-invalid-schema.cfg")), "Schema desconhecido deve ser rejeitado."):
		return

	director.call("reset_progress", TEST_SAVE)
	director.queue_free()
	await process_frame
	print("PASS: 5 regiões, 15 missões, 5 mapas greybox, progressão, save/load e validação.")
	quit(0)


func _expect(condition: bool, message: String) -> bool:
	if condition:
		return true
	push_error(message)
	quit(1)
	return false
