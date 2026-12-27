extends Node

signal test_finished(success: bool, details: String)

const SERVER_PEER_ID: int = 1
const MAX_CLIENTS: int = 4
const TEST_STEP_DISTANCE: float = 0.5
const WATCHDOG_SECONDS: float = 12.0
const MAX_VERTICAL_INPUT: float = 0.0001

var _role: String = ""
var _last_request_id_by_peer: Dictionary = {}
var _last_authoritative_sequence: int = 0
var _authoritative_position: Vector3 = Vector3.ZERO
var _server_rejected_oversized_direction: bool = false
var _server_rejected_vertical_direction: bool = false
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

	# Os dois primeiros pacotes são inválidos e devem ser rejeitados pelo servidor.
	request_move.rpc_id(SERVER_PEER_ID, Vector3(5.0, 0.0, 0.0), 1)
	request_move.rpc_id(SERVER_PEER_ID, Vector3(0.0, 1.0, 0.0), 2)
	# O terceiro pacote contém apenas intenção horizontal de movimento.
	request_move.rpc_id(SERVER_PEER_ID, Vector3(1.0, 0.0, 0.0), 3)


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
		print("NETWORK_SERVER_REJECTED_UNKNOWN_PEER")
		return

	var previous_request_id: int = int(_last_request_id_by_peer.get(sender_id, 0))
	if request_id <= previous_request_id or request_id > 1000000:
		print("NETWORK_SERVER_REJECTED_REQUEST_SEQUENCE")
		return
	_last_request_id_by_peer[sender_id] = request_id

	var components_are_finite: bool = (
		is_finite(direction.x)
		and is_finite(direction.y)
		and is_finite(direction.z)
	)
	if not components_are_finite:
		print("NETWORK_SERVER_REJECTED_NON_FINITE_INPUT")
		return

	if absf(direction.y) > MAX_VERTICAL_INPUT:
		_server_rejected_vertical_direction = true
		print("NETWORK_SERVER_REJECTED_VERTICAL_DIRECTION")
		return

	if direction.length_squared() > 1.0001:
		_server_rejected_oversized_direction = true
		print("NETWORK_SERVER_REJECTED_OVERSIZED_DIRECTION")
		return

	if direction.length_squared() < 0.0001:
		print("NETWORK_SERVER_REJECTED_EMPTY_INPUT")
		return

	# Só o servidor altera a posição e gera as sequências autoritativas.
	_authoritative_position += direction.normalized() * TEST_STEP_DISTANCE
	_last_authoritative_sequence += 1
	print(
		"NETWORK_SERVER_AUTHORITY_APPLIED peer=%d request=%d sequence=%d"
		% [sender_id, request_id, _last_authoritative_sequence]
	)

	# O servidor gera a sequência; o ID de requisição do cliente não é propagado como sequência.
	receive_authoritative_state.rpc(_authoritative_position, _last_authoritative_sequence)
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

	if sequence != 1:
		_finish(false, "CLIENT_ERROR: primeira sequência autoritativa deveria ser 1.")
		return

	print("NETWORK_CLIENT_AUTHORITY_VERIFIED peer=%d sequence=%d" % [sender_id, sequence])
	_finish(true, "NETWORK_CLIENT_PASS: intenção validada e estado autoritativo recebido.")


func _finish_server_after_replication() -> void:
	if _server_finished:
		return
	_server_finished = true

	await get_tree().create_timer(0.35).timeout
	if not _server_rejected_oversized_direction:
		_finish(false, "SERVER_ERROR: vetor acima do limite não foi rejeitado.")
		return
	if not _server_rejected_vertical_direction:
		_finish(false, "SERVER_ERROR: componente vertical do cliente não foi rejeitada.")
		return
	if _authoritative_position.distance_to(Vector3(TEST_STEP_DISTANCE, 0.0, 0.0)) > 0.001:
		_finish(false, "SERVER_ERROR: estado final calculado incorretamente.")
		return
	if _last_authoritative_sequence != 1:
		_finish(false, "SERVER_ERROR: sequência autoritativa não foi gerada pelo servidor.")
		return

	_finish(true, "NETWORK_SERVER_PASS: vetores inválidos rejeitados e estado/sequência gerados pelo servidor.")


func _finish(success: bool, details: String) -> void:
	if is_queued_for_deletion():
		return
	test_finished.emit(success, details)
