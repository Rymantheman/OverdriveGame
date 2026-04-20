extends CharacterBody2D

var health = 50
var max_health = 50
var SPEED = 100

var team = "enemy"

var bullet = preload("res://scenes/projectile.tscn")
var shot_cd = 0.5

var player_ref

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if player_ref != null:
		shot_cd -= delta
		if shot_cd <= 0:
			shot_cd = 0.5
			var tmpBullet = bullet.instantiate()
			tmpBullet.position = position
			tmpBullet.rotation = position.angle_to_point(player_ref.position)
			tmpBullet.velocity = Vector2(1, 0).rotated(position.angle_to_point(player_ref.position)) * 300
			tmpBullet.team = team
			tmpBullet.damage = 1
			tmpBullet.modulate = Color(255, 0, 0)
			get_parent().get_parent().get_node("Bullets").add_child(tmpBullet)
		
		if health <= 0:
			queue_free()

func die_fire(): #TODO: ADD FIREY DEATH ANIMATION BEFORE THEY DISAPPEAR
	print("DEAD BY FIRE OH NOOOOOOOOOOOOOOOOOOOOOO")
	queue_free()
