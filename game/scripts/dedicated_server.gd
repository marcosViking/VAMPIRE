extends Node

const NETWORK_HARNESS_SCRIPT: Script = preload("res://tests/network_harness.gd")
const DEFAULT_PORT: int = 24816


func _ready() -> void:
	var port := _read_port_argument()
	if port < 1024 or port > 65535:
		push_error("Porta do servidor deve estar entre 1024 e 65535.")
		get_tree().quit(2)
		return

	var harness := Node.new()
	harness.name = "NetworkHarness"
	harness.set_script(NETWORK_HARNESS_SCRIPT)
	get_tree().root.add_child(harness, true)
	harness.connect("test_finished", Callable(self, "_on_smoke_finished"))

	var error: int = harness.call("start", "server", "127.0.0.1", port)
	if error != OK:
		get_tree().quit(1)
		return

	print("VAMPIRE_DEDICATED_SERVER_READY port=%d" % port)


func _read_port_argument() -> int:
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with("--port="):
			var port_text := argument.trim_prefix("--port=")
			if port_text.is_valid_int():
				return int(port_text)
	return DEFAULT_PORT


func _on_smoke_finished(success: bool, details: String) -> void:
	print(details)
	if not success:
		get_tree().quit(1)
