extends SceneTree

const HARNESS_SCRIPT: Script = preload("res://tests/network_harness.gd")


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var arguments: PackedStringArray = OS.get_cmdline_user_args()
	if arguments.size() < 2:
		push_error("Uso: network_smoke_test.gd server PORT ou client ADDRESS PORT.")
		quit(2)
		return

	var role: String = arguments[0]
	var address: String = "127.0.0.1"
	var port: int = 0

	if role == "server":
		port = int(arguments[1])
	elif role == "client" and arguments.size() >= 3:
		address = arguments[1]
		port = int(arguments[2])
	else:
		push_error("Argumentos de multiplayer inválidos.")
		quit(2)
		return

	if port < 1024 or port > 65535:
		push_error("A porta do smoke test deve estar entre 1024 e 65535.")
		quit(2)
		return

	var harness := Node.new()
	harness.name = "NetworkHarness"
	harness.set_script(HARNESS_SCRIPT)
	root.add_child(harness, true)
	harness.connect("test_finished", Callable(self, "_on_test_finished"))

	var error: int = harness.call("start", role, address, port)
	if error != OK:
		quit(1)


func _on_test_finished(success: bool, details: String) -> void:
	print(details)
	call_deferred("_quit_after_network_grace", success)


func _quit_after_network_grace(success: bool) -> void:
	# Keep the ENet peer alive briefly so the server completes the multicast send.
	await create_timer(0.5).timeout
	quit(0 if success else 1)
