extends Node

var peer: ENetMultiplayerPeer
var players = {}

func _ready():
    peer = ENetMultiplayerPeer.new()
    peer.create_server(1234, 32)
    Multiplayer.multiplayer_peer = peer
    multiplayer.peer_connected.connect(_on_peer_connected)
    multiplayer.peer_disconnected.connect(_on_peer_disconnected)
    print("Server running on port 1234")

func _on_peer_connected(id):
    print("Player connected: ", id)
    players[id] = Vector2.ZERO

func _on_peer_disconnected(id):
    print("Player disconnected: ", id)
    players.erase(id)

func _process(delta):
    # Broadcast player positions to everyone
    for id in players.keys():
        rpc_unreliable("update_player_position", id, players[id])

@rpc(any_peer)
func update_player_position(id: int, pos: Vector2):
    players[id] = pos
