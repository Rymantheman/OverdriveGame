extends Node2D

@onready var timer: Timer = $Timer
@onready var powerup_scene: PackedScene

var powerups = ["overdrive", "invincible", "firerate", "nuke"]
var overdrive_region = Rect2(Vector2(563.0, 172.0), Vector2(12.0, 12.0))
var invincible_region = Rect2(Vector2(546.0, 172.0), Vector2(12.0, 12.0))
var firerate_region = Rect2(Vector2(580.0, 172.0), Vector2(12.0, 12.0))
var nuke_region = Rect2(Vector2(768.0, 155.0), Vector2(12.0, 11.0))

func _ready():
	powerup_scene = preload("res://scenes/powerups.tscn")

func _on_timer_timeout() -> void:
	var power_rand = powerups.pick_random()
	spawn_powerup(power_rand)
	
func spawn_powerup(power):
	# TODO: Spawn at random location ON SCREEN
	# TODO: Do not spawn on water or non-walkable blocks
	# TODO: Give powerups a percent chance of spawning
	
	var x = randi() % 300
	var y = randi() % 300
	
	# Locks the position of the powerup to the middle of a tile
	x = int(x / 16) * 16 + 8
	y = int(y / 16) * 16 + 8
	
	var new_scene = powerup_scene.instantiate()
	add_child(new_scene)
	
	# Change sprite to correct ones
	# NOTE: In Powerup scene -> Sprite -> Texture -> Resource
	#	Check "local to scene" to allow sprites to change 
	#	without affecting the other instantiated scenes.
	match power:
		"overdrive":
			new_scene.get_child(0).texture.region = overdrive_region
		"invincible":
			new_scene.get_child(0).texture.region = invincible_region
		"firerate":
			new_scene.get_child(0).texture.region = firerate_region
		"nuke":
			new_scene.get_child(0).texture.region = nuke_region

	# Set the position of the powerups
	new_scene.position.x = x
	new_scene.position.y = y
