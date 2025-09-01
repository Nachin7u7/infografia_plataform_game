extends Node2D

var rn = RandomNumberGenerator.new()
const FireballScene = preload("res://scenes/fireball.tscn")

@onready var timer: Timer = $Timer
@export var animation_player: AnimationPlayer

func _ready() -> void:
	timer.one_shot = true
	timer.wait_time = rn.randi_range(1, 3)
	timer.stop()
	animation_player.play("idle_a")

func shoot_fireball():
	var fireball_instance = FireballScene.instantiate()
	get_parent().add_child(fireball_instance)
	fireball_instance.global_position = global_position
	fireball_instance.direction = Vector2.UP.rotated(rotation)
	fireball_instance.speed = rn.randi_range(30, 200)

func _on_timer_timeout() -> void:
	shoot_fireball()
	timer.wait_time = rn.randi_range(1, 3)
	timer.start()

func _on_activate_zone_body_entered(_body: Node2D) -> void:
	animation_player.get_animation("attack_A").loop = true
	animation_player.play("attack_A")
	timer.start()

func _on_activate_zone_body_exited(_body: Node2D) -> void:
	animation_player.play("idle_a")
	timer.stop()
