extends Node

signal test_finished(success: bool, details: String)

const SERVER_PEER_ID: int = 1
const MAX_CLIENTS: int = 4
const TEST_STEP_DISTANCE: float = 0.5
const WATCHDOG_SECONDS: float = 12.0

var _role: String = ""
var _last_request_id_by_peer: Dictionary = {}
var _last_authoritative_sequence: int = 0
var _authoritative_position: Vector3 = Vector3.ZERO
var _server_rejected_invalid_input: bool = false
var _server_finished: bool = false
var _client_request_sent: bool = false


func start(role: String, address: String, port: int) -> int:
	_role = role
	get_tree().create_timer(WATCHDOG_SECONDS).timeout.connect(_on_watchdog_timeout)

	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	multiplayer.connection_failed.connect(_on_connection_failed)
	multiplayer.server_disconnected.connect(_on_server_disconnected)

	var peer := ENetMultiplayerPeer.new()
	var error: int = OK

	if _role == "server":
		peer.set_bind_ip("127.0.0.1")
		error = peer.create_server(port, MAX_CLIENTS)
		if error != OK:
			_finish(false, "SERVER_ERROR: create_server retornou %s." % error)
			return error
		multiplayer.multiplayer_peer = peer
		print("NETWORK_SERVER_READY port=%d" % port)
	elif _role == "client":
		error = peer.create_client(address, port)
		if error != OK:
			_finish(false, "CLIENT_ERROR: create_client retornou %s." % error)
			return error
		multiplayer.multiplayer_peer = peer
		print("NETWORK_CLIENT_CONNECTING address=%s port=%d" % [address, port])
	else:
		_finish(false, "TEST_ERROR: modo deve ser server ou client.")
		return ERR_INVALID_PARAMETER

	return OK


func _on_peer_connected(peer_id: int) -> void:
	if not multiplayer.is_server():
		return
	print("NETWORK_SERVER_PEER_CONNECTED id=%d" % peer_id)


func _on_connected_to_server() -> void:
	if _role != "client" or _client_request_sent:
		return

	_client_request_sent = true
	print("NETWORK_CLIENT_CONNECTED peer_id=%d" % multiplayer.get_unique_id())

	# O primeiro pacote é deliberadamente inválido e deve ser rejeitado pelo servidor.
	request_move.rpc_id(SERVER_PEER_ID, Vector3(5.0, 0.0, 0.0), 1)
	# O segundo pacote contém apenas intenção de movimento; o servidor calcula o novo estado.
	request_move.rpc_id(SERVER_PEER_ID, Vector3(1.0, 0.0, 0.0), 2)


func _on_connection_failed() -> void:
	_finish(false, "CLIENT_ERROR: conexão ENet falhou.")


func _on_server_disconnected() -> void:
	_finish(false, "CLIENT_ERROR: servidor desconectou antes da replicação.")


func _on_watchdog_timeout() -> void:
	_finish(false, "TIMEOUT: handshake, validação ou replicação não terminou.")


@rpc("any_peer", "call_remote", "reliable")
func request_move(direction: Vector3, request_id: int) -> void:
	if not multiplayer.is_server():
		return

	var sender_id: int = multiplayer.get_remote_sender_id()
	if sender_id <= SERVER_PEER_ID or not multiplayer.get_peers().has(sender_id):
		_server_rejected_invalid_input = true
		print("NETWORK_SERVER_REJECTED_UNKNOWN_PEER")
		return

	var previous_request_id: int = int(_last_request_id_by_peer.get(sender_id, 0))
	if request_id <= previous_request_id or request_id > 1000000:
		_server_rejected_invalid_input = true
		print("NETWORK_SERVER_REJECTED_REQUEST_SEQUENCE")
		return
	_last_request_id_by_peer[sender_id] = request_id

	var components_are_finite: bool = (
		is_finite(direction.x)
		and is_finite(direction.y)
		and is_finite(direction.z)
	)
	if not components_are_finite or direction.length_squared() > 1.0001:
		_server_rejected_invalid_input = true
		print("NETWORK_SERVER_REJECTED_INVALID_INPUT")
		return

	if direction.length_squared() < 0.0001:
		_server_rejected_invalid_input = true
		print("NETWORK_SERVER_REJECTED_EMPTY_INPUT")
		return

	# Só o servidor altera a posição autoritativa. O cliente nunca envia uma posição.
	_authoritative_position += direction.normalized() * TEST_STEP_DISTANCE
	print("NETWORK_SERVER_AUTHORITY_APPLIED peer=%d request=%d" % [sender_id, request_id])

	# O estado validado é replicado a partir da autoridade (peer 1).
	receive_authoritative_state.rpc(_authoritative_position, request_id)
	_finish_server_after_replication()


@rpc("authority", "call_remote", "reliable")
func receive_authoritative_state(position: Vector3, sequence: int) -> void:
	if multiplayer.is_server():
		return

	var sender_id: int = multiplayer.get_remote_sender_id()
	if sender_id != SERVER_PEER_ID:
		_finish(false, "CLIENT_ERROR: estado recebido de peer sem autoridade.")
		return

	if sequence <= _last_authoritative_sequence:
		_finish(false, "CLIENT_ERROR: sequência de estado repetida ou fora de ordem.")
		return
	_last_authoritative_sequence = sequence

	var expected_position := Vector3(TEST_STEP_DISTANCE, 0.0, 0.0)
	if position.distance_to(expected_position) > 0.001:
		_finish(false, "CLIENT_ERROR: posição replicada não corresponde ao cálculo do servidor.")
		return

	print("NETWORK_CLIENT_AUTHORITY_VERIFIED peer=%d sequence=%d" % [sender_id, sequence])
	_finish(true, "NETWORK_CLIENT_PASS: intenção validada e estado autoritativo recebido.")


func _finish_server_after_replication() -> void:
	if _server_finished:
		return
	_server_finished = true

	await get_tree().create_timer(0.35).timeout
	if not _server_rejected_invalid_input:
		_finish(false, "SERVER_ERROR: entrada inválida não foi rejeitada.")
		return
	if _authoritative_position.distance_to(Vector3(TEST_STEP_DISTANCE, 0.0, 0.0)) > 0.001:
		_finish(false, "SERVER_ERROR: estado final calculado incorretamente.")
		return

	_finish(true, "NETWORK_SERVER_PASS: entrada inválida rejeitada e posição calculada pela autoridade.")


func _finish(success: bool, details: String) -> void:
	if is_queued_for_deletion():
		return
	test_finished.emit(success, details)
