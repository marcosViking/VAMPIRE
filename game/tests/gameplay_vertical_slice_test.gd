extends SceneTree

const PROFILE_SCRIPT: Script = preload("res://scripts/character_profile.gd")
const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")
const MAIN_SCENE: PackedScene = preload("res://scenes/main.tscn")
const SAVE_SYSTEM = preload("res://scripts/save_system.gd")
const CAMPAIGN_DIRECTOR_SCRIPT = preload("res://scripts/campaign_director.gd")


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var human: Dictionary = PROFILE_SCRIPT.defaults_for(&"human")
	var vampire: Dictionary = PROFILE_SCRIPT.defaults_for(&"vampire")
	var werewolf: Dictionary = PROFILE_SCRIPT.defaults_for(&"werewolf")
	if not _expect(human.max_health != vampire.max_health, "Humano e Vampiro precisam ter perfis distintos."):
		return
	if not _expect(vampire.resource_name == "Sangue", "O recurso do Vampiro deve ser Sangue."):
		return
	if not _expect(werewolf.resource_name == "Fúria", "O recurso do Lobisomem deve ser Fúria."):
		return

	var player := PLAYER_SCENE.instantiate() as CharacterBody3D
	if not _expect(player != null, "A cena do jogador precisa instanciar."):
		return
	root.add_child(player)
	await process_frame

	var ai_enemy := _spawn_enemy(Vector3(0.0, 0.0, -4.0)) as CharacterBody3D
	ai_enemy.call("_update_combat_intent", 0.016, player)
	if not _expect(float(ai_enemy.velocity.z) > 0.0, "Sentinela deve gerar movimento de perseguição em direção ao jogador."):
		return
	ai_enemy.global_position = Vector3(0.0, 0.0, -1.0)
	ai_enemy.set("_attack_timer", 0.0)
	var health_before_ai_attack := float(player.get("health"))
	ai_enemy.call("_update_combat_intent", 0.016, player)
	if not _expect(float(player.get("health")) < health_before_ai_attack, "Sentinela dentro do alcance deve atacar e causar dano."):
		return
	await _clear_enemies()
	player.set("health", player.get("max_health"))

	var melee_target := _spawn_enemy(Vector3(0.0, 0.0, -1.4))
	var initial_melee_health: float = float(melee_target.get("health"))
	player.call("attack_nearby")
	var after_first_melee: float = float(melee_target.get("health"))
	if not _expect(after_first_melee < initial_melee_health, "Ataque básico precisa aplicar dano ao inimigo próximo."):
		return
	if not _expect(not bool(player.call("attack_nearby")), "Cooldown deve impedir um segundo ataque imediato."):
		return
	await _clear_enemies()

	if not _expect(not bool(player.call("set_character_class", &"mage")), "Classe inválida deve ser rejeitada."):
		return
	player.call("set_character_class", &"human")
	var resource_before_empty := float(player.get("resource"))
	player.set("resource", 0.0)
	if not _expect(not bool(player.call("activate_class_ability")), "Habilidade sem recurso deve ser rejeitada."):
		return
	if not _expect(is_zero_approx(float(player.get("resource"))), "Tentativa sem recurso não pode produzir saldo negativo."):
		return
	player.set("resource", resource_before_empty)
	var resource_before_no_target := float(player.get("resource"))
	if not _expect(not bool(player.call("activate_class_ability")), "Habilidade sem alvo deve ser rejeitada."):
		return
	if not _expect(is_equal_approx(float(player.get("resource")), resource_before_no_target), "Habilidade sem alvo não pode consumir recurso."):
		return
	var human_target := _spawn_enemy(Vector3(0.0, 0.0, -8.0))
	var human_initial: float = float(human_target.get("health"))
	var human_resource: float = float(player.get("resource"))
	if not _expect(bool(player.call("activate_class_ability")), "Disparo Tático deve ser ativado quando há alvo e Foco."):
		return
	await process_frame
	if not _expect(human_target.health < human_initial, "Disparo Tático deve atingir um alvo distante."):
		return
	if not _expect(float(player.get("resource")) < human_resource, "Disparo Tático deve consumir Foco."):
		return
	await _clear_enemies()

	player.set("health", 57.5)
	player.set("resource", 40.0)
	var human_health_ratio := float(player.get("health")) / float(player.get("max_health"))
	var human_resource_ratio := float(player.get("resource")) / float(player.get("max_resource"))
	player.call("set_character_class", &"vampire")
	if not _expect(is_equal_approx(float(player.get("health")) / float(player.get("max_health")), human_health_ratio), "Trocar classe não pode restaurar vida."):
		return
	if not _expect(is_equal_approx(float(player.get("resource")) / float(player.get("max_resource")), human_resource_ratio), "Trocar classe deve preservar a proporção do recurso."):
		return
	var vampire_resource_during_cooldown := float(player.get("resource"))
	if not _expect(not bool(player.call("activate_class_ability")), "Trocar classe não pode zerar o cooldown anterior."):
		return
	if not _expect(is_equal_approx(float(player.get("resource")), vampire_resource_during_cooldown), "Cooldown deve impedir consumo de recurso."):
		return
	player.set("_ability_cooldown_left", 0.0)
	player.set("health", 45.0)
	var vampire_target := _spawn_enemy(Vector3(0.0, 0.0, -2.5))
	var vampire_initial: float = float(vampire_target.get("health"))
	var vampire_resource: float = player.get("resource")
	player.call("activate_class_ability")
	await process_frame
	if not _expect(vampire_target.health < vampire_initial, "Toque Predatório deve causar dano próximo."):
		return
	if not _expect(player.get("health") > 45.0, "Toque Predatório deve recuperar vida."):
		return
	if not _expect(float(player.get("resource")) < vampire_resource, "Toque Predatório deve consumir Sangue."):
		return
	var vampire_resource_after_first: float = float(player.get("resource"))
	if not _expect(not bool(player.call("activate_class_ability")), "Cooldown deve impedir Toque Predatório imediato."):
		return
	if not _expect(is_equal_approx(float(player.get("resource")), vampire_resource_after_first), "Cooldown não pode consumir Sangue novamente."):
		return
	await _clear_enemies()

	var vampire_health_ratio := float(player.get("health")) / float(player.get("max_health"))
	var vampire_resource_ratio := float(player.get("resource")) / float(player.get("max_resource"))
	player.call("set_character_class", &"werewolf")
	if not _expect(is_equal_approx(float(player.get("health")) / float(player.get("max_health")), vampire_health_ratio), "Troca para Lobisomem não pode restaurar vida."):
		return
	if not _expect(is_equal_approx(float(player.get("resource")) / float(player.get("max_resource")), vampire_resource_ratio), "Troca para Lobisomem deve preservar recurso."):
		return
	var werewolf_resource_during_cooldown := float(player.get("resource"))
	if not _expect(not bool(player.call("activate_class_ability")), "Troca de classe não pode zerar cooldown do Vampiro."):
		return
	if not _expect(is_equal_approx(float(player.get("resource")), werewolf_resource_during_cooldown), "Cooldown do Vampiro deve impedir consumo imediato."):
		return
	player.set("_ability_cooldown_left", 0.0)
	# Isola o teste da habilidade da classe após validar que a troca preservou o saldo.
	player.set("resource", player.get("max_resource"))
	var werewolf_target := _spawn_enemy(Vector3(2.0, 0.0, -2.0))
	var werewolf_initial: float = float(werewolf_target.get("health"))
	var werewolf_targets: Array = player.call("_get_enemies_in_radius", float(werewolf.ability_range))
	if not _expect(werewolf_targets.size() == 1, "Ruptura Feral deve encontrar exatamente um inimigo dentro do raio. Jogador=%s Alvo=%s Distância=%s" % [str(player.global_position), str(werewolf_target.global_position), str(player.global_position.distance_to(werewolf_target.global_position))]):
		return
	if not _expect(bool(player.call("activate_class_ability")), "Ruptura Feral deve ativar com Fúria suficiente. Recurso=%s Custo=%s Cooldown=%s" % [str(player.get("resource")), str(werewolf.ability_cost), str(player.get("_ability_cooldown_left"))]):
		return
	await process_frame
	if not _expect(werewolf_target.health < werewolf_initial, "Ruptura Feral deve atingir alvos em área."):
		return
	if not _expect(player.get("is_feral_form"), "Ruptura Feral deve ativar a forma feral temporária."):
		return
	await _clear_enemies()
	var reward_enemy := _spawn_enemy(Vector3(0.0, 0.0, -2.0))
	await process_frame
	var xp_before_kill: int = int(player.get("experience"))
	reward_enemy.call("take_damage", 1000.0, player)
	var xp_after_first_kill: int = int(player.get("experience"))
	reward_enemy.call("take_damage", 1000.0, player)
	if not _expect(xp_after_first_kill == xp_before_kill + 25, "Derrotar um inimigo deve conceder XP."):
		return
	if not _expect(int(player.get("experience")) == xp_after_first_kill, "Morte idempotente não pode conceder XP duas vezes."):
		return
	await process_frame

	var saved_xp: int = int(player.get("experience"))
	if not _expect(bool(player.call("set_character_name", "Mara Vesper")), "Nome válido deve ser aceito."):
		return
	if not _expect(not bool(player.call("set_character_name", "   ")), "Nome vazio deve ser rejeitado."):
		return
	var name_with_control := "Mara" + String.chr(133) + "Vesper"
	if not _expect(not bool(player.call("set_character_name", name_with_control)), "Nome com caractere de controle C1 deve ser rejeitado."):
		return
	player.call("gain_experience", 120)
	if not _expect(int(player.get("level")) >= 2, "Ganhar 100 XP deve avançar o nível."):
		return
	player.set("_attack_cooldown_left", 0.0)
	var level_damage_target := _spawn_enemy(Vector3(0.0, 0.0, -1.4))
	var level_damage_before := float(level_damage_target.get("health"))
	var displayed_melee_damage := float(player.call("get_character_sheet").melee_damage)
	if not _expect(bool(player.call("attack_nearby")), "Ataque básico deve permanecer disponível após subir de nível."):
		return
	await process_frame
	var applied_melee_damage := level_damage_before - float(level_damage_target.get("health"))
	if not _expect(is_equal_approx(applied_melee_damage, displayed_melee_damage), "Dano da ficha deve corresponder ao dano real após subir de nível."):
		return
	await _clear_enemies()
	var save_path := "user://playtest-0.2-character.cfg"
	if not _expect(bool(player.call("save_character", save_path)), "Salvar personagem deve retornar sucesso."):
		return
	player.call("set_character_class", &"human")
	if not _expect(bool(player.call("load_character", save_path)), "Carregar personagem deve retornar sucesso."):
		return
	if not _expect(player.get("character_class") == &"werewolf", "Load deve restaurar a classe salva."):
		return
	if not _expect(player.get("character_name") == "Mara Vesper", "Load deve restaurar o nome salvo."):
		return
	if not _expect(int(player.get("experience")) > saved_xp, "Load deve restaurar XP e progressão."):
		return

	var invalid_payload := {
		"character_class": &"mage",
		"display_name": "Invalid",
		"level": 1,
		"experience": 0,
		"health": 10.0,
		"resource": 10.0,
		"position": Vector3.ZERO
	}
	if not _expect(not bool(SAVE_SYSTEM.save_character("user://invalid-character.cfg", invalid_payload)), "Save deve rejeitar classe inválida."):
		return
	var invalid_schema := ConfigFile.new()
	invalid_schema.set_value("meta", "schema_version", 999)
	if not _expect(invalid_schema.save("user://invalid-schema.cfg") == OK, "Fixture de schema inválido deve ser gravada."):
		return
	if not _expect(SAVE_SYSTEM.load_character("user://invalid-schema.cfg").is_empty(), "Load deve rejeitar versão de schema desconhecida."):
		return

	var invalid_numeric_payload := invalid_payload.duplicate(true)
	invalid_numeric_payload["character_class"] = &"human"
	invalid_numeric_payload["health"] = "10"
	if not _expect(not bool(SAVE_SYSTEM.save_character("user://invalid-numeric.cfg", invalid_numeric_payload)), "Save deve rejeitar valor numérico armazenado como texto."):
		return

	player.set("level", 98)
	player.set("experience", 90)
	player.call("gain_experience", 500)
	if not _expect(int(player.get("level")) == 99, "Progressão deve alcançar o nível máximo."):
		return
	if not _expect(int(player.get("experience")) == 99, "XP no nível máximo deve ser limitado a 99 e permanecer compatível com o schema."):
		return
	var sheet: Dictionary = player.call("get_character_sheet")
	if not _expect(is_equal_approx(float(sheet["melee_damage"]), float(player.call("_get_melee_damage"))), "Ficha deve exibir o mesmo dano calculado pelo combate."):
		return
	if not _expect(bool(player.call("save_character", save_path)), "Save no nível máximo deve continuar válido."):
		return

	player.call("take_damage", 100000.0)
	await process_frame
	if not _expect(not bool(player.get("is_alive")), "Dano letal deve colocar o jogador em estado morto."):
		return
	if not _expect(not bool(player.call("attack_nearby")), "Jogador morto não pode atacar."):
		return
	if not _expect(not bool(player.call("activate_class_ability")), "Jogador morto não pode usar habilidade."):
		return

	player.queue_free()
	await process_frame

	var campaign_reset := CAMPAIGN_DIRECTOR_SCRIPT.new() as Node
	campaign_reset.call("reset_progress")
	campaign_reset.free()

	var main_scene := MAIN_SCENE.instantiate() as Node3D
	if not _expect(main_scene != null, "A cena principal precisa instanciar."):
		return
	root.add_child(main_scene)
	await process_frame

	var main_player := main_scene.get("_player") as CharacterBody3D
	var status_label := main_scene.get("_status_label") as Label
	var health_bar := main_scene.get("_health_bar") as ProgressBar
	var resource_bar := main_scene.get("_resource_bar") as ProgressBar
	if not _expect(main_player != null, "A cena principal deve criar o personagem jogável."):
		return
	if not _expect(status_label != null and health_bar != null and resource_bar != null, "HUD deve instanciar os rótulos e barras obrigatórios."):
		return
	main_scene.call("_update_hud")
	if not _expect(status_label.text.contains("Sobrevivente"), "HUD deve exibir o nome atual do personagem."):
		return
	if not _expect(is_equal_approx(health_bar.value, float(main_player.get("health"))), "Barra de vida deve refletir o estado real do jogador."):
		return
	if not _expect(is_equal_approx(resource_bar.value, float(main_player.get("resource"))), "Barra de recurso deve refletir o estado real do jogador."):
		return

	main_scene.call("_toggle_character_sheet")
	var sheet_label := main_scene.get("_sheet_label") as Label
	if not _expect(sheet_label.text.contains("Nome: Sobrevivente"), "Ficha deve exibir o nome real do personagem."):
		return
	if not _expect(sheet_label.text.contains("Dano corpo a corpo"), "Ficha deve exibir o dano derivado."):
		return

	main_scene.call("_apply_character_name", "Mara Vesper")
	if not _expect(bool(main_player.call("save_character")), "A interface deve conseguir salvar o personagem no destino padrão."):
		return
	main_scene.call("_apply_character_name", "Outro Nome")
	main_scene.call("_load_character")
	var name_input := main_scene.get("_name_input") as LineEdit
	if not _expect(name_input.text == "Mara Vesper", "Carregar save deve atualizar o campo de nome da interface."):
		return

	var main_xp_before := int(main_player.get("experience")) + (int(main_player.get("level")) - 1) * 100
	var mission_enemies := get_nodes_in_group("enemies")
	if not _expect(mission_enemies.size() == 3, "A missão deve criar três Sentinelas Corrompidas."):
		return
	for mission_enemy in mission_enemies:
		mission_enemy.call("take_damage", 1000.0, main_player)
	await process_frame
	if not _expect(bool(main_scene.get("mission_completed")), "Derrotar os três alvos deve concluir a missão."):
		return
	var main_xp_after := int(main_player.get("experience")) + (int(main_player.get("level")) - 1) * 100
	if not _expect(main_xp_after == main_xp_before + 125, "A missão deve conceder 25 XP por alvo e 50 XP de conclusão. Antes=%d Depois=%d Nível=%d XP restante=%d" % [main_xp_before, main_xp_after, int(main_player.get("level")), int(main_player.get("experience"))]):
		return
	var objective_label := main_scene.get("_objective_label") as Label
	if not _expect(objective_label.text.contains("MISSÃO CONCLUÍDA"), "HUD deve refletir a conclusão da missão."):
		return
	var campaign_director := main_scene.get("_campaign") as Node
	if not _expect(int(campaign_director.get("current_mission_index")) == 0, "Concluir uma missão não pode pular automaticamente."):
		return
	main_scene.call("_advance_campaign")
	await process_frame
	if not _expect(int(campaign_director.get("current_mission_index")) == 1, "ENTER deve avançar para a segunda missão."):
		return
	if not _expect(not bool(main_scene.get("mission_completed")), "A próxima missão deve começar em estado ativo."):
		return
	if not _expect(get_nodes_in_group("enemies").size() == 4, "A segunda missão deve carregar quatro inimigos."):
		return

	print("PASS: gameplay, IA, HUD/ficha, missão, campanha, progressão e save/load.")
	campaign_director.call("reset_progress")
	main_scene.queue_free()
	await process_frame
	quit(0)


func _spawn_enemy(position: Vector3) -> Node3D:
	var enemy := ENEMY_SCENE.instantiate() as Node3D
	root.add_child(enemy)
	enemy.global_position = position
	return enemy


func _clear_enemies() -> void:
	for enemy in get_nodes_in_group("enemies"):
		if is_instance_valid(enemy):
			enemy.queue_free()
	await process_frame


func _expect(condition: bool, message: String) -> bool:
	if condition:
		return true
	push_error(message)
	quit(1)
	return false
