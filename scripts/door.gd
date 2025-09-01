extends Area2D


@export var closed_texture: Texture2D
@export var open_texture: Texture2D

var is_open: bool = false

func _ready() -> void:
	close()
	$Area2D.set_deferred("monitoring", false)


func open():
	$Area2D/CollisionShape2D.disabled = true
	$Sprite2D.texture = open_texture
	$Area2D.set_deferred("monitoring", true)
	is_open = true

func close():
	$Area2D/CollisionShape2D.disabled = false
	$Sprite2D.texture = closed_texture
	$Area2D.set_deferred("monitoring", false)
	is_open = false

func _on_body_entered(_body: Node2D) -> void:
	if is_open:
		print("WIN!")
		var main_node = get_tree().get_current_scene()
		if main_node.has_method("show_win_message"):
			main_node.show_win_message()
