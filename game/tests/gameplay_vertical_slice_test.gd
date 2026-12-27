extends SceneTree

const PROFILE_SCRIPT: Script = preload("res://scripts/character_profile.gd")
const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")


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

	var melee_target := _spawn_enemy(Vector3(0.0, 0.0, -1.4))
	var initial_melee_health: float = float(melee_target.get("health"))
	player.call("attack_nearby")
	await process_frame
	if not _expect(melee_target.health < initial_melee_health, "Ataque básico precisa aplicar dano ao inimigo próximo."):
		return
	await _clear_enemies()

	player.call("set_character_class", &"human")
	var human_target := _spawn_enemy(Vector3(0.0, 0.0, -8.0))
	var human_initial: float = float(human_target.get("health"))
	var human_resource: float = player.get("resource")
	player.call("activate_class_ability")
	await process_frame
	if not _expect(human_target.health < human_initial, "Disparo Tático deve atingir um alvo distante."):
		return
	if not _expect(player.get("resource") < human_resource, "Disparo Tático deve consumir Foco."):
		return
	await _clear_enemies()

	player.call("set_character_class", &"vampire")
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
	if not _expect(player.get("resource") < vampire_resource, "Toque Predatório deve consumir Sangue."):
		return
	await _clear_enemies()

	player.call("set_character_class", &"werewolf")
	var werewolf_target := _spawn_enemy(Vector3(2.0, 0.0, -2.0))
	var werewolf_initial: float = float(werewolf_target.get("health"))
	player.call("activate_class_ability")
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
	await process_frame
	if not _expect(int(player.get("experience")) == xp_before_kill + 25, "Derrotar um inimigo deve conceder XP exatamente uma vez."):
		return

	var saved_xp: int = int(player.get("experience"))
	if not _expect(bool(player.call("set_character_name", "Mara Vesper")), "Nome válido deve ser aceito."):
		return
	if not _expect(not bool(player.call("set_character_name", "   ")), "Nome vazio deve ser rejeitado."):
		return
	player.call("gain_experience", 120)
	if not _expect(int(player.get("level")) >= 2, "Ganhar 100 XP deve avançar o nível."):
		return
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

	player.call("take_damage", 100000.0)
	await process_frame
	if not _expect(not bool(player.get("is_alive")), "Dano letal deve colocar o jogador em estado morto."):
		return

	print("PASS: perfil de classe, combate, habilidades, inimigo, XP, progressão e save/load.")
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
