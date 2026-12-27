extends SceneTree

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var player := PLAYER_SCENE.instantiate() as CharacterBody3D
	if not _expect(player != null, "A cena do personagem precisa instanciar um CharacterBody3D."):
		return

	root.add_child(player)
	await process_frame

	var visual_root := player.get_node("VisualRoot") as Node3D
	if not _expect(visual_root.has_node("HumanTorso"), "A classe Humano deve gerar uma silhueta própria."):
		return

	player.call("set_character_class", &"vampire")
	await process_frame
	if not _expect(visual_root.has_node("VampireCoatLeft"), "A classe Vampiro deve gerar casaco e silhueta próprios."):
		return
	if not _expect(not visual_root.has_node("HumanTorso"), "A apresentação Humana anterior deve ser removida ao trocar de classe."):
		return

	player.call("set_character_class", &"werewolf")
	await process_frame
	if not _expect(visual_root.has_node("WerewolfMuzzle"), "A classe Lobisomem deve gerar focinho e silhueta bestial."):
		return
	if not _expect(visual_root.has_node("WerewolfEarLeft"), "A classe Lobisomem deve gerar orelhas próprias."):
		return

	player.call("set_character_class", &"human")
	await process_frame
	if not _expect(visual_root.has_node("HumanTorso"), "A apresentação Humana deve ser restaurada."):
		return

	var isometric_camera := player.get_node_or_null("IsometricPivot/IsometricCamera") as Camera3D
	var first_person_camera := player.get_node_or_null("FirstPersonPivot/FirstPersonCamera") as Camera3D
	if not _expect(isometric_camera != null, "Câmera isométrica ausente."):
		return
	if not _expect(first_person_camera != null, "Câmera em primeira pessoa ausente."):
		return
	if not _expect(isometric_camera.projection == Camera3D.PROJECTION_ORTHOGONAL, "A câmera isométrica deve usar projeção ortogonal."):
		return
	if not _expect(first_person_camera.projection == Camera3D.PROJECTION_PERSPECTIVE, "A câmera em primeira pessoa deve usar perspectiva."):
		return
	if not _expect(isometric_camera.current and not first_person_camera.current, "A câmera inicial deve ser a isométrica."):
		return
	if not _expect(get_nodes_in_group("player").size() == 1, "O protótipo deve possuir exatamente um personagem lógico."):
		return

	player.call("set_camera_mode", &"first_person")
	await process_frame
	if not _expect(player.get("camera_mode") == &"first_person", "A troca para primeira pessoa não atualizou o modo."):
		return
	if not _expect(first_person_camera.current and not isometric_camera.current, "A troca de câmera deve ativar apenas a câmera em primeira pessoa."):
		return
	if not _expect(not player.get_node("VisualRoot").visible, "O corpo de apresentação não deve ocupar a câmera em primeira pessoa."):
		return

	player.call("set_camera_mode", &"isometric")
	await process_frame
	if not _expect(player.get("camera_mode") == &"isometric", "O retorno à câmera isométrica falhou."):
		return
	if not _expect(isometric_camera.current and first_person_camera.current == false, "A câmera isométrica deve voltar a ser a única ativa."):
		return
	if not _expect(player.get_node("VisualRoot").visible, "O corpo deve voltar a aparecer no modo isométrico."):
		return

	var animated_arm := visual_root.get_node("HumanArmLeft") as MeshInstance3D
	var resting_rotation := animated_arm.rotation.x
	var player_physics_was_enabled := player.is_physics_processing()
	player.set_physics_process(false)
	visual_root.call("set_animation_speed", 5.0)
	for _frame in range(12):
		await process_frame
	if not _expect(absf(animated_arm.rotation.x - resting_rotation) > 0.01, "As silhuetas devem ter balanço procedural de membros ao mover."):
		return
	visual_root.call("set_animation_speed", 0.0)
	player.set_physics_process(player_physics_was_enabled)

	var pivot := player.get_node("IsometricPivot") as Node3D
	var fixed_camera_yaw := pivot.global_rotation.y
	player.rotation.y = 1.2
	await physics_frame
	if not _expect(
		is_equal_approx(pivot.global_rotation.y, fixed_camera_yaw),
		"A câmera isométrica não deve herdar a rotação do personagem."
	):
		return
	if not _expect(
		pivot.global_position.distance_to(player.global_position + Vector3(0.0, 1.45, 0.0)) < 0.05,
		"O pivô isométrico deve acompanhar a posição do personagem."
	):
		return

	var start_position := player.global_position
	Input.action_press("move_forward")
	for _frame in range(18):
		await physics_frame
	Input.action_release("move_forward")
	var horizontal_delta := Vector2(
		player.global_position.x - start_position.x,
		player.global_position.z - start_position.z
	).length()
	if not _expect(horizontal_delta > 0.1, "O input de movimento deve deslocar o mesmo personagem."):
		return

	# Em primeira pessoa, o movimento para frente deve seguir o yaw da câmera ativa.
	player.velocity = Vector3.ZERO
	player.rotation.y = PI / 2.0
	player.call("set_camera_mode", &"first_person")
	await physics_frame
	var first_person_start := player.global_position
	Input.action_press("move_forward")
	for _frame in range(18):
		await physics_frame
	Input.action_release("move_forward")
	var first_person_delta := player.global_position - first_person_start
	if not _expect(
		first_person_delta.x < -0.1 and absf(first_person_delta.z) < absf(first_person_delta.x) * 0.5,
		"O movimento para frente em primeira pessoa deve seguir a orientação da câmera."
	):
		return

	print("PASS: duas câmeras, uma entidade lógica, alternância e movimento relativo à câmera.")
	quit(0)


func _expect(condition: bool, message: String) -> bool:
	if condition:
		return true
	push_error(message)
	quit(1)
	return false
