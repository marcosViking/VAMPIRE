extends SceneTree

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")
const WORLD_SCRIPT = preload("res://scripts/campaign_world.gd")


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	print("VISUAL_SMOKE: build-city-start")
	var world := WORLD_SCRIPT.new() as Node3D
	world.call("build_region", {
		"id": "gothic_city",
		"name": "Cidade Velha de Santa Bruma",
		"ground_color": "#25232b",
		"wall_color": "#45404a",
		"accent_color": "#a52f48",
		"light_color": "#d8a66c"
	}, {"id": "sb-01", "title": "Ecos no Campanário"})
	print("VISUAL_SMOKE: build-city-finished")
	for required_node in [
		"Ground/WetCobblestone",
		"CathedralNave",
		"CathedralRoseWindow_Backing",
		"CathedralTower_-1_Masonry",
		"OldTownGate_LeftPier",
		"OldTown_21_0_Structure",
		"StreetLamp_00_WarmLight",
		"PlazaFountainBase",
		"Gravestone_00_Body",
		"RegionLandmark_gothic_city"
	]:
		if not _expect(world.get_node_or_null(required_node) != null, "Cenário gótico perdeu o elemento obrigatório: %s" % required_node):
			return

	print("VISUAL_SMOKE: city-elements-verified")
	var player := PLAYER_SCENE.instantiate() as CharacterBody3D
	if not _expect(player != null, "O personagem visual precisa instanciar.") :
		return
	root.add_child(player)
	print("VISUAL_SMOKE: player-ready")
	await process_frame
	await process_frame

	var visual_root := player.get_node("VisualRoot") as Node3D
	if not _expect(visual_root.has_node("HumanChestplate"), "O Humano precisa de armadura e detalhes de vestuário.") :
		return
	if not _expect(visual_root.has_node("HumanSwordSheath"), "O Humano precisa apresentar equipamento legível.") :
		return

	player.call("set_camera_mode", &"first_person")
	print("VISUAL_SMOKE: first-person-set")
	await process_frame
	var view_model := player.get_node_or_null("FirstPersonPivot/FirstPersonCamera/FirstPersonArmsAndHands") as Node3D
	if not _expect(view_model != null and view_model.visible, "Primeira pessoa precisa exibir os braços e o equipamento do personagem.") :
		return
	if not _expect(not visual_root.visible, "A câmera em primeira pessoa não pode mostrar a malha de corpo inteiro sobre a câmera.") :
		return

	player.call("set_character_class", &"vampire")
	print("VISUAL_SMOKE: vampire-set")
	await process_frame
	view_model = player.get_node("FirstPersonPivot/FirstPersonCamera/FirstPersonArmsAndHands") as Node3D
	if not _expect(visual_root.has_node("VampireCape") and visual_root.has_node("VampireEyeLeft"), "O Vampiro precisa de capa e identidade facial própria.") :
		return
	if not _expect(view_model.has_node("VampireBloodOrb"), "O poder vampírico precisa de apresentação própria em primeira pessoa.") :
		return

	player.call("set_character_class", &"werewolf")
	print("VISUAL_SMOKE: werewolf-set")
	await process_frame
	view_model = player.get_node("FirstPersonPivot/FirstPersonCamera/FirstPersonArmsAndHands") as Node3D
	if not _expect(visual_root.has_node("WerewolfMuzzle") and visual_root.has_node("WerewolfFangLeft"), "O Lobisomem precisa de focinho, presas e silhueta bestial.") :
		return
	if not _expect(view_model.has_node("WerewolfViewClaw_0"), "A primeira pessoa do Lobisomem precisa exibir garras.") :
		return
	visual_root.call("set_feral_state", true)
	print("VISUAL_SMOKE: feral-set")
	if not _expect(visual_root.has_node("WerewolfFeralAura"), "A Ruptura Feral precisa alterar visualmente a forma do Lobisomem.") :
		return

	var enemy := ENEMY_SCENE.instantiate() as CharacterBody3D
	root.add_child(enemy)
	print("VISUAL_SMOKE: sentinel-ready")
	await process_frame
	var sentinel_visual := enemy.get_node_or_null("SentinelVisual") as Node3D
	if not _expect(sentinel_visual != null, "Sentinela precisa instanciar a apresentação blindada.") :
		return
	for required_piece in ["SentinelBreastplate", "SentinelCore", "SentinelHelm", "SentinelHornLeft", "SentinelCloak"]:
		if not _expect(sentinel_visual.has_node(required_piece), "Sentinela perdeu a peça visual: %s" % required_piece) :
			return

	enemy.queue_free()
	player.queue_free()
	await process_frame
	print("PASS: ambiente gótico, materiais, HUD-ready actors, três classes, viewmodels e Sentinela.")
	quit(0)


func _expect(condition: bool, message: String) -> bool:
	if condition:
		return true
	push_error(message)
	quit(1)
	return false
