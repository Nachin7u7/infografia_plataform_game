extends Node2D

@onready var door: Area2D = $Door

@onready var player = $Player

func _ready() -> void:
	$Key.collected.connect(player.collect_key)
	$Key.collected.connect(door.open)
	door.body_entered.connect(door._on_body_entered)

# Permitir enlazar el Label de victoria desde el editor
@export var win_label: Label

# Añadir función para mostrar mensaje de victoria
func show_win_message():
	if win_label:
		win_label.text = "¡Ganaste!"
		win_label.show()
		get_tree().paused = true
