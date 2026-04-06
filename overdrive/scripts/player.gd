extends CharacterBody2D

var health = 100
var max_health = 100
var SPEED = 200

var team = "player"

var bullet = preload("res://scenes/projectile.tscn")

#Not Implemented Yet
var rock_speed = 0.05
var max_rock = 0.2
var cur_rock = 0.0
var rock_dir = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("Click"):
		var tmpBullet = bullet.instantiate()
		tmpBullet.position = position
		tmpBullet.rotation = position.angle_to_point(get_global_mouse_position())
		tmpBullet.velocity = Vector2(1, 0).rotated(position.angle_to_point(get_global_mouse_position())) * 400
		tmpBullet.team = team
		tmpBullet.damage = 10
		get_parent().add_child(tmpBullet)
	
	if health <= 0:
		get_tree().quit()
	
	var vel = Vector2(0, 0)
	if Input.is_action_pressed("Up"):
		vel[1] -= 1
	if Input.is_action_pressed("Down"):
		vel[1] += 1
	if Input.is_action_pressed("Left"):
		vel[0] -= 1
	if Input.is_action_pressed("Right"):
		vel[0] += 1
	velocity = Vector2(vel.normalized()[0] * SPEED, vel.normalized()[1] * SPEED)
	move_and_slide()
