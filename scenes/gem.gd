extends Area2D

@export var player_path: NodePath

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.name == "Player":
		if player_path != NodePath(""):
			var player = get_node(player_path)
			player.can_stomp = true
		queue_free()
