extends Node2D

@onready var timer: Timer = $SpawnTimer
@onready var powerup_scene: PackedScene
var cam: Node2D

var powerups = ["overdrive", "invincible", "firerate", "nuke"]
var weights = PackedFloat32Array([0.5, 0.25, 0.35, 0.005])
var powers_sprites = {
	"overdrive": Rect2(Vector2(563.0, 172.0), Vector2(12.0, 12.0)),
	"invincible": Rect2(Vector2(546.0, 172.0), Vector2(12.0, 12.0)),
	"firerate": Rect2(Vector2(580.0, 172.0), Vector2(12.0, 12.0)),
	"nuke": Rect2(Vector2(768.0, 155.0), Vector2(12.0, 11.0))
}
var rng = RandomNumberGenerator.new()

func _ready():
	powerup_scene = preload("res://scenes/powerups.tscn")
	cam = get_parent().get_node("Player").get_child(0)

func _on_spawn_timer_timeout() -> void:
	randomize()
	var power_rand = powerups[rng.rand_weighted(weights)]
	spawn_powerup(power_rand)
	
func spawn_powerup(power):
	# TODO: Give powerups a PERCENT chance of spawning
	
	var pos = rand_location()
	
	# Create new instance of powerup
	var new_scene = powerup_scene.instantiate()
	add_child(new_scene)
	
	# Make it so it is not visible for a split second, so if spawns at bad location nobody will notice
	var timer := Timer.new()
	add_child(timer)
	timer.wait_time = 0.5
	timer.one_shot = true
	
	# For when timer is up
	var timerout = func _on_timer_timeout():
		if new_scene != null:
			if new_scene.get_child(0) != null:
				new_scene.get_child(0).visible = true # Make visible again
			else:
				print("Child null")
		else:
			print("Base null")
	
		
	new_scene.get_child(0).visible = false # Make sprite invisible
	timer.start()
	timer.timeout.connect(timerout)
	
	# Set the position of the new powerup
	new_scene.global_position.x = pos[0]
	new_scene.global_position.y = pos[1]
	
	# Set new powerup to correct sprite
	new_scene.get_child(0).texture.region = powers_sprites[power]
	# Set type of powerup in new powerup scene
	new_scene.powerup_type = power
	
func rand_location():
	var x = randi() % 400 + cam.global_position.x -200
	var y = randi() % 300 + cam.global_position.y -150
	
	# Locks the position of the powerup to the middle of a tile
	x = int(x / 16) * 16 + 8
	y = int(y / 16) * 16 + 8
	
	return Vector2(x, y)
