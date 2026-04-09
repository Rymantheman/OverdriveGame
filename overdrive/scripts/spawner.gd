extends Node2D

@onready var timer: Timer = $Timer
@onready var powerup_scene: PackedScene

var powerups = ["overdrive", "invincible", "firerate", "nuke"]
var powers_sprites = {
	"overdrive": Rect2(Vector2(563.0, 172.0), Vector2(12.0, 12.0)),
	"invincible": Rect2(Vector2(546.0, 172.0), Vector2(12.0, 12.0)),
	"firerate": Rect2(Vector2(580.0, 172.0), Vector2(12.0, 12.0)),
	"nuke": Rect2(Vector2(768.0, 155.0), Vector2(12.0, 11.0))
}

func _ready():
	powerup_scene = preload("res://scenes/powerups.tscn")

func _on_timer_timeout() -> void:
	var power_rand = powerups.pick_random()
	spawn_powerup(power_rand)
	
func spawn_powerup(power):
	# TODO: Spawn at random location ON SCREEN
	# TODO: Do not spawn on water or non-walkable blocks
	# TODO: Give powerups a percent chance of spawning
	
	var cam: Node2D = get_node("Player").get_child(0)

	var x = randi() % 400 + cam.global_position.x -200
	var y = randi() % 400 + cam.global_position.y -200
	
	# Locks the position of the powerup to the middle of a tile
	x = int(x / 16) * 16 + 8
	y = int(y / 16) * 16 + 8
	
	# Create new instance of powerup
	var new_scene = powerup_scene.instantiate()
	add_child(new_scene)
	
	# Set new powerup to correct sprite
	new_scene.get_child(0).texture.region = powers_sprites[power] 
	# Set type of powerup in new powerup scene
	new_scene.powerup_type = power
	
	# Set the position of the new powerup
	new_scene.global_position.x = x
	new_scene.global_position.y = y
