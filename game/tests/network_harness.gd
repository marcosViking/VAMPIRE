extends Node

signal test_finished(success: bool, details: String)

const SERVER_PEER_ID: int = 1
const MAX_CLIENTS: int = 4
const EXPECTED_CLIENTS: int = 2
const ENET_CHANNELS: int = 2
const TEST_STEP_DISTANCE: float = 0.5
const WATCHDOG_SECONDS: float = 12.0
const MAX_VERTICAL_INPUT: float = 0.0001

var _role: String = ""
var _last_request_id_by_peer: Dictionary = {}
var _last_authoritative_sequence: int = 0
var _authoritative_position: Vector3 = Vector3.ZERO
var _server_rejected_oversized_direction: Dictionary = {}
var _server_rejected_vertical_direction: Dictionary = {}
var _server_connected_peers: Dictionary = {}
var _server_valid_peers: Dictionary = {}
var _server_finished: bool = false
var _client_request_sent: bool = false
var _client_states_received: int = 0
var _test_completed: bool = false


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
		peer.set_bind_ip(address if not address.is_empty() else "127.0.0.1")
		error = peer.create_server(port, MAX_CLIENTS, ENET_CHANNELS)
		if error != OK:
			_finish(false, "SERVER_ERROR: create_server retornou %s." % error)
			return error
		multiplayer.multiplayer_peer = peer
		print("NETWORK_SERVER_READY port=%d" % port)
	elif _role == "client":
		error = peer.create_client(address, port, ENET_CHANNELS)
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
	_server_connected_peers[peer_id] = true
	print("NETWORK_SERVER_PEER_CONNECTED id=%d" % peer_id)


func _on_connected_to_server() -> void:
	if _role != "client" or _client_request_sent:
		return

	_client_request_sent = true
	print("NETWORK_CLIENT_CONNECTED peer_id=%d" % multiplayer.get_unique_id())
	request_move.rpc_id(SERVER_PEER_ID, Vector3(5.0, 0.0, 0.0), 1)
	request_move.rpc_id(SERVER_PEER_ID, Vector3(0.0, 1.0, 0.0), 2)
	request_move.rpc_id(SERVER_PEER_ID, Vector3(1.0, 0.0, 0.0), 3)


func _on_connection_failed() -> void:
	_finish(false, "CLIENT_ERROR: conexão ENet falhou.")


func _on_server_disconnected() -> void:
	_finish(false, "CLIENT_ERROR: servidor desconectou antes das duas atualizações.")


func _on_watchdog_timeout() -> void:
	if _test_completed:
		return
	_finish(false, "TIMEOUT: handshake, validação ou replicação de dois clientes não terminou.")


@rpc("any_peer", "call_remote", "reliable")
func request_move(direction: Vector3, request_id: int) -> void:
	if not multiplayer.is_server():
		return

	var sender_id: int = multiplayer.get_remote_sender_id()
	if sender_id <= SERVER_PEER_ID or not multiplayer.get_peers().has(sender_id):
		print("NETWORK_SERVER_REJECTED_UNKNOWN_PEER")
		return

	var previous_request_id: int = int(_last_request_id_by_peer.get(sender_id, 0))
	if request_id <= previous_request_id or request_id > 1000000:
		print("NETWORK_SERVER_REJECTED_REQUEST_SEQUENCE peer=%d" % sender_id)
		return
	_last_request_id_by_peer[sender_id] = request_id

	var components_are_finite: bool = (
		is_finite(direction.x)
		and is_finite(direction.y)
		and is_finite(direction.z)
	)
	if not components_are_finite:
		print("NETWORK_SERVER_REJECTED_NON_FINITE_INPUT peer=%d" % sender_id)
		return

	if absf(direction.y) > MAX_VERTICAL_INPUT:
		_server_rejected_vertical_direction[sender_id] = true
		print("NETWORK_SERVER_REJECTED_VERTICAL_DIRECTION peer=%d" % sender_id)
		_try_finish_server_after_replication()
		return

	if direction.length_squared() > 1.0001:
		_server_rejected_oversized_direction[sender_id] = true
		print("NETWORK_SERVER_REJECTED_OVERSIZED_DIRECTION peer=%d" % sender_id)
		_try_finish_server_after_replication()
		return

	if direction.length_squared() < 0.0001:
		print("NETWORK_SERVER_REJECTED_EMPTY_INPUT peer=%d" % sender_id)
		return

	_server_valid_peers[sender_id] = true
	print("NETWORK_SERVER_VALID_INTENT peer=%d request=%d" % [sender_id, request_id])
	_try_finish_server_after_replication()


@rpc("authority", "call_remote", "reliable")
func receive_authoritative_state(position: Vector3, sequence: int) -> void:
	if multiplayer.is_server():
		return

	var sender_id: int = multiplayer.get_remote_sender_id()
	if sender_id != SERVER_PEER_ID:
		_finish(false, "CLIENT_ERROR: estado recebido de peer sem autoridade.")
		return

	if sequence != _last_authoritative_sequence + 1:
		_finish(false, "CLIENT_ERROR: sequência autoritativa repetida ou fora de ordem.")
		return

	var expected_position := Vector3(TEST_STEP_DISTANCE * float(sequence), 0.0, 0.0)
	if position.distance_to(expected_position) > 0.001:
		_finish(false, "CLIENT_ERROR: estado replicado não corresponde ao cálculo do servidor.")
		return

	_last_authoritative_sequence = sequence
	_client_states_received += 1
	print("NETWORK_CLIENT_AUTHORITY_VERIFIED peer=%d sequence=%d" % [sender_id, sequence])

	if _client_states_received == EXPECTED_CLIENTS:
		_finish(true, "NETWORK_CLIENT_PASS: duas atualizações autoritativas recebidas.")


func _try_finish_server_after_replication() -> void:
	if _server_finished:
		return
	if _server_connected_peers.size() < EXPECTED_CLIENTS:
		return
	if _server_valid_peers.size() < EXPECTED_CLIENTS:
		return

	for peer_id in _server_connected_peers.keys():
		if not bool(_server_rejected_oversized_direction.get(peer_id, false)):
			return
		if not bool(_server_rejected_vertical_direction.get(peer_id, false)):
			return

	# Aguarda todos os peers e validações antes de enviar qualquer estado.
	# Assim os dois clientes recebem a mesma sequência desde o primeiro pacote.
	_server_finished = true
	var ordered_peer_ids: Array = _server_connected_peers.keys()
	ordered_peer_ids.sort()
	for peer_id in ordered_peer_ids:
		_authoritative_position += Vector3.RIGHT * TEST_STEP_DISTANCE
		_last_authoritative_sequence += 1
		print(
			"NETWORK_SERVER_AUTHORITY_APPLIED peer=%d sequence=%d"
			% [peer_id, _last_authoritative_sequence]
		)
		receive_authoritative_state.rpc(_authoritative_position, _last_authoritative_sequence)

	await get_tree().create_timer(0.35).timeout
	if _last_authoritative_sequence != EXPECTED_CLIENTS:
		_finish(false, "SERVER_ERROR: esperadas duas sequências autoritativas.")
		return
	var expected_position := Vector3(TEST_STEP_DISTANCE * float(EXPECTED_CLIENTS), 0.0, 0.0)
	if _authoritative_position.distance_to(expected_position) > 0.001:
		_finish(false, "SERVER_ERROR: posição final calculada incorretamente.")
		return

	_finish(true, "NETWORK_SERVER_PASS: dois clientes, entradas inválidas rejeitadas, duas sequências autoritativas.")


func _finish(success: bool, details: String) -> void:
	if _test_completed or is_queued_for_deletion():
		return
	_test_completed = true
	test_finished.emit(success, details)
