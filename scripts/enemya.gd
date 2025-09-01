extends Node2D

func _ready():
	add_to_group("enemies")

func die():
	queue_free()


func _on_activate_zone_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_activate_zone_body_exited(body: Node2D) -> void:
	pass # Replace with function body.
