extends Node2D
# NOTE: This is currently attached to the test world. Will be different later.
@onready var timer: Timer = $Timer
@export var p_scene: PackedScene

func _ready() -> void:
	p_scene = preload("res://scenes/powerups.tscn")

func _process(delta: float) -> void:
	pass

func _on_timer_timeout() -> void:
	spawn_powerup()
	
func spawn_powerup():
	# TODO: Replace this with spawning at random
	#	location (on screen with Camera2D)
	var x = randi() % 400 + 20
	var y = randi() % 400 + 20
	
	var new_scene = p_scene.instantiate()
	add_child(new_scene)
	new_scene.position.x = x
	new_scene.position.y = y
